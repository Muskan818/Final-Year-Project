import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/auth_providers.dart';
import '../../domain/auth_exception.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_page_scaffold.dart';

/// Step 1 of password recovery: the user enters their email and a reset code
/// is sent.
///
/// For privacy, the same confirmation is shown whether or not an account
/// exists for the email, so the screen can't be used to discover which emails
/// are registered. On success it opens [Routes.resetPassword] with the email.
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  /// Creates the forgot-password screen.
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  /// Validates the email, requests a reset code, then opens the reset screen.
  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final email = _emailController.text.trim();

    setState(() => _isLoading = true);
    try {
      await ref
          .read(authRepositoryProvider)
          .requestPasswordReset(email: email);
      if (!mounted) return;
      AppSnackBar.success(
        context,
        'If an account exists for this email, a reset code has been sent.',
      );
      context.push(
        '${Routes.resetPassword}?email=${Uri.encodeQueryComponent(email)}',
      );
    } catch (error) {
      if (mounted) AppSnackBar.error(context, authErrorMessage(error));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthPageScaffold(
      showBack: true,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AuthHeader(
              icon: Icons.lock_reset_rounded,
              title: 'Forgot your password?',
              subtitle:
                  'Enter the email you registered with and we’ll send you a code to reset your password.',
            ),
            AppTextField(
              controller: _emailController,
              label: 'Email',
              hint: 'name@example.com',
              prefixIcon: Icons.mail_outline_rounded,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.email],
              enabled: !_isLoading,
              onFieldSubmitted: (_) => _submit(),
              validator: Validators.email,
            ),
            const SizedBox(height: 24),
            AppButton(
              label: 'Send reset code',
              isLoading: _isLoading,
              onPressed: _isLoading ? null : _submit,
            ),
            const SizedBox(height: 12),
            AppButton(
              label: 'Back to sign in',
              variant: AppButtonVariant.text,
              onPressed: _isLoading ? null : () => context.go(Routes.login),
            ),
          ],
        ),
      ),
    );
  }
}
