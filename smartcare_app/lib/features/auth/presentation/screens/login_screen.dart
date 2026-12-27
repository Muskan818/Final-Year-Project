import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/auth_exception.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_page_scaffold.dart';
import '../widgets/google_button.dart';
import '../widgets/or_divider.dart';

/// Sign-in screen shared by every role.
///
/// Supports email + password and Google. After a successful sign-in the
/// router redirects to the correct home screen for the user's role, so this
/// screen does not navigate by itself.
///
/// Biometric unlock is intentionally not part of this screen yet. It will be
/// added with the Account & Security settings, because it unlocks an existing
/// saved session and needs an opt-in switch.
class LoginScreen extends ConsumerStatefulWidget {
  /// Creates the login screen.
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _isGoogleLoading = false;

  /// True while any sign-in request is running.
  bool get _isBusy => _isLoading || _isGoogleLoading;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// Validates the form and signs in with email and password.
  ///
  /// Shows an error snackbar if the request fails. On success the router
  /// redirects automatically.
  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isLoading = true);
    try {
      await ref.read(authControllerProvider.notifier).signIn(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          );
    } catch (error) {
      if (mounted) AppSnackBar.error(context, authErrorMessage(error));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  /// Signs in with Google.
  Future<void> _signInWithGoogle() async {
    FocusScope.of(context).unfocus();

    setState(() => _isGoogleLoading = true);
    try {
      await ref.read(authControllerProvider.notifier).signInWithGoogle();
    } catch (error) {
      if (mounted) AppSnackBar.error(context, authErrorMessage(error));
    } finally {
      if (mounted) setState(() => _isGoogleLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AuthPageScaffold(
      child: AutofillGroup(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              const AuthHeader(
                showLogo: true,
                title: 'Welcome back',
                subtitle:
                    'Sign in to continue managing your family’s health.',
              ),
              AppTextField(
                controller: _emailController,
                label: 'Email',
                hint: 'name@example.com',
                prefixIcon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                enabled: !_isBusy,
                validator: Validators.email,
              ),
              const SizedBox(height: 16),
              AppPasswordField(
                controller: _passwordController,
                textInputAction: TextInputAction.done,
                enabled: !_isBusy,
                onFieldSubmitted: (_) => _submit(),
                validator: (value) => (value == null || value.isEmpty)
                    ? 'Password is required'
                    : null,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed:
                      _isBusy ? null : () => context.push(Routes.forgotPassword),
                  child: const Text('Forgot password?'),
                ),
              ),
              const SizedBox(height: 8),
              AppButton(
                label: 'Sign in',
                isLoading: _isLoading,
                onPressed: _isBusy ? null : _submit,
              ),
              const SizedBox(height: 20),
              const OrDivider(),
              const SizedBox(height: 20),
              GoogleButton(
                label: 'Continue with Google',
                isLoading: _isGoogleLoading,
                onPressed: _isBusy ? null : _signInWithGoogle,
              ),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'New to SmartCare?',
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: context.mutedText),
                  ),
                  TextButton(
                    onPressed: _isBusy ? null : () => context.go(Routes.register),
                    child: const Text('Create account'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
