import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/auth_providers.dart';
import '../../data/mock_auth_repository.dart';
import '../../domain/auth_exception.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_page_scaffold.dart';

/// Step 2 of password recovery: enter the 6-digit code and choose a new
/// password.
///
/// The screen has two states: the form, and a success view shown after the
/// password has been changed (with a button back to sign-in). A 30-second
/// cooldown limits how often the code can be re-sent.
///
/// [email] normally arrives from the forgot-password screen. If it is empty
/// (for example when opened from a deep link), an email field is shown.
class ResetPasswordScreen extends ConsumerStatefulWidget {
  /// Creates the reset-password screen for [email].
  const ResetPasswordScreen({super.key, this.email = ''});

  /// Email address the reset code was sent to.
  final String email;

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  /// Seconds the user must wait before requesting another code.
  static const int _resendCooldownSeconds = 30;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  bool _isLoading = false;
  bool _isResending = false;
  bool _completed = false;
  int _secondsLeft = 0;
  Timer? _cooldownTimer;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.email);
    // A code was just sent by the previous screen.
    if (widget.email.isNotEmpty) _startCooldown();
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    _emailController.dispose();
    _codeController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  /// Starts the "resend code" countdown.
  void _startCooldown() {
    _cooldownTimer?.cancel();
    _secondsLeft = _resendCooldownSeconds;
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _secondsLeft--;
        if (_secondsLeft <= 0) timer.cancel();
      });
    });
  }

  /// Checks that the code field contains exactly six digits.
  String? _validateCode(String? value) {
    final code = (value ?? '').trim();
    if (code.isEmpty) return 'Enter the code from your email';
    if (code.length != 6) return 'The code has 6 digits';
    return null;
  }

  /// Requests a new reset code, then restarts the cooldown.
  Future<void> _resendCode() async {
    final email = _emailController.text.trim();
    if (Validators.email(email) != null) {
      AppSnackBar.error(context, 'Enter a valid email address first.');
      return;
    }

    setState(() => _isResending = true);
    try {
      await ref
          .read(authRepositoryProvider)
          .requestPasswordReset(email: email);
      if (!mounted) return;
      AppSnackBar.success(context, 'A new code has been sent.');
      _startCooldown();
    } catch (error) {
      if (mounted) AppSnackBar.error(context, authErrorMessage(error));
    } finally {
      if (mounted) setState(() => _isResending = false);
    }
  }

  /// Validates the form and sets the new password.
  ///
  /// On success, switches to the success view.
  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isLoading = true);
    try {
      await ref.read(authRepositoryProvider).resetPassword(
            email: _emailController.text.trim(),
            code: _codeController.text.trim(),
            newPassword: _passwordController.text,
          );
      if (mounted) setState(() => _completed = true);
    } catch (error) {
      if (mounted) AppSnackBar.error(context, authErrorMessage(error));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthPageScaffold(
      showBack: !_completed,
      child: _completed ? _buildSuccess(context) : _buildForm(context),
    );
  }

  /// The form: code, new password and confirmation.
  Widget _buildForm(BuildContext context) {
    final theme = Theme.of(context);
    final canResend = _secondsLeft <= 0 && !_isResending && !_isLoading;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthHeader(
            icon: Icons.password_rounded,
            title: 'Reset your password',
            subtitle: widget.email.isEmpty
                ? 'Enter your email, the 6-digit code we sent you and a new password.'
                : 'Enter the 6-digit code sent to ${widget.email} and choose a new password.',
          ),
          if (kDebugMode) ...[
            const InlineBanner(
              type: StatusType.info,
              title: 'Demo mode',
              message: 'The mock backend accepts the code ${MockAuthRepository.demoResetCode}.',
            ),
            const SizedBox(height: 16),
          ],
          if (widget.email.isEmpty) ...[
            AppTextField(
              controller: _emailController,
              label: 'Email',
              prefixIcon: Icons.mail_outline_rounded,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              enabled: !_isLoading,
              validator: Validators.email,
            ),
            const SizedBox(height: 16),
          ],
          AppTextField(
            controller: _codeController,
            label: '6-digit code',
            prefixIcon: Icons.pin_outlined,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            maxLength: 6,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            autofillHints: const [AutofillHints.oneTimeCode],
            enabled: !_isLoading,
            validator: _validateCode,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: canResend ? _resendCode : null,
              child: Text(
                _secondsLeft > 0
                    ? 'Resend code in ${_secondsLeft}s'
                    : (_isResending ? 'Sending…' : 'Resend code'),
              ),
            ),
          ),
          const SizedBox(height: 4),
          AppPasswordField(
            controller: _passwordController,
            label: 'New password',
            hint: 'At least 8 characters',
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.newPassword],
            enabled: !_isLoading,
            validator: Validators.password,
          ),
          const SizedBox(height: 16),
          AppPasswordField(
            controller: _confirmController,
            label: 'Confirm new password',
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.newPassword],
            enabled: !_isLoading,
            onFieldSubmitted: (_) => _submit(),
            validator: Validators.matches(() => _passwordController.text),
          ),
          const SizedBox(height: 24),
          AppButton(
            label: 'Reset password',
            isLoading: _isLoading,
            onPressed: _isLoading ? null : _submit,
          ),
          const SizedBox(height: 12),
          Text(
            'Use a password you don’t use anywhere else.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(color: context.faintText),
          ),
        ],
      ),
    );
  }

  /// The confirmation shown after the password has been changed.
  Widget _buildSuccess(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 56),
        Center(
          child: IconBadge(
            icon: Icons.check_circle_rounded,
            color: StatusType.success.accent,
            background: StatusType.success.background(false),
            size: 96,
            iconSize: 52,
            radius: 30,
          ),
        ),
        const SizedBox(height: 28),
        Text(
          'Password updated',
          style: theme.textTheme.headlineMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10),
        Text(
          'Your password has been changed. You can now sign in with your new password.',
          style: theme.textTheme.bodyMedium?.copyWith(color: context.mutedText),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),
        AppButton(
          label: 'Back to sign in',
          onPressed: () => context.go(Routes.login),
        ),
      ],
    );
  }
}
