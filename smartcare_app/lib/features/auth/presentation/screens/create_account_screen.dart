import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/auth_exception.dart';
import '../../domain/user_role.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_page_scaffold.dart';
import '../widgets/google_button.dart';
import '../widgets/or_divider.dart';
import '../widgets/role_selector.dart';

/// Registration screen shared by every self-registering role.
///
/// The user enters their name, email and password, chooses a role (patient,
/// caregiver or healthcare viewer) and accepts the terms. Administrators are
/// never created here. After success the router redirects to the role's home
/// screen.
///
/// Registering with Google creates a patient account by default. Biometric
/// setup is offered later from Account & Security.
class CreateAccountScreen extends ConsumerStatefulWidget {
  /// Creates the registration screen.
  const CreateAccountScreen({super.key});

  @override
  ConsumerState<CreateAccountScreen> createState() =>
      _CreateAccountScreenState();
}

class _CreateAccountScreenState extends ConsumerState<CreateAccountScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  UserRole _role = UserRole.patient;
  bool _acceptedTerms = false;
  bool _showTermsError = false;
  bool _isLoading = false;
  bool _isGoogleLoading = false;

  /// True while any registration request is running.
  bool get _isBusy => _isLoading || _isGoogleLoading;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  /// Validates the form and the terms checkbox, then creates the account.
  ///
  /// Shows an error snackbar if the request fails. On success the router
  /// redirects automatically.
  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    final formValid = _formKey.currentState?.validate() ?? false;
    if (!_acceptedTerms) setState(() => _showTermsError = true);
    if (!formValid || !_acceptedTerms) return;

    setState(() => _isLoading = true);
    try {
      await ref.read(authControllerProvider.notifier).register(
            fullName: _nameController.text.trim(),
            email: _emailController.text.trim(),
            password: _passwordController.text,
            role: _role,
          );
    } catch (error) {
      if (mounted) AppSnackBar.error(context, authErrorMessage(error));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  /// Registers / signs in with Google (patient role by default).
  Future<void> _signUpWithGoogle() async {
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
    final linkStyle = TextStyle(
      color: theme.colorScheme.primary,
      fontWeight: FontWeight.w600,
    );

    return AuthPageScaffold(
      showBack: true,
      child: AutofillGroup(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AuthHeader(
                icon: Icons.person_add_alt_1_rounded,
                title: 'Create your account',
                subtitle:
                    'Organise medicines, appointments and records, and care together with your family.',
              ),
              AppTextField(
                controller: _nameController,
                label: 'Full name',
                prefixIcon: Icons.person_outline_rounded,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.name],
                enabled: !_isBusy,
                validator: Validators.compose([
                  Validators.requiredField('Full name'),
                  Validators.minLength(2),
                ]),
              ),
              const SizedBox(height: 16),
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
              const SizedBox(height: 20),
              RoleSelector(
                selected: _role,
                enabled: !_isBusy,
                onChanged: (role) => setState(() => _role = role),
              ),
              const SizedBox(height: 10),
              AppPasswordField(
                controller: _passwordController,
                hint: 'At least 8 characters',
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.newPassword],
                enabled: !_isBusy,
                validator: Validators.password,
              ),
              const SizedBox(height: 16),
              AppPasswordField(
                controller: _confirmController,
                label: 'Confirm password',
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.newPassword],
                enabled: !_isBusy,
                onFieldSubmitted: (_) => _submit(),
                validator: Validators.matches(() => _passwordController.text),
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: _acceptedTerms,
                    onChanged: _isBusy
                        ? null
                        : (value) => setState(() {
                              _acceptedTerms = value ?? false;
                              if (_acceptedTerms) _showTermsError = false;
                            }),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text.rich(
                        TextSpan(
                          text: 'I agree to the ',
                          children: [
                            // TODO: open the real Terms / Privacy pages.
                            TextSpan(text: 'Terms of Service', style: linkStyle),
                            const TextSpan(text: ' and '),
                            TextSpan(text: 'Privacy Policy', style: linkStyle),
                          ],
                        ),
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: context.mutedText),
                      ),
                    ),
                  ),
                ],
              ),
              if (_showTermsError)
                Padding(
                  padding: const EdgeInsets.only(left: 12, bottom: 4),
                  child: Text(
                    'Please accept the terms to continue',
                    style: TextStyle(
                      color: theme.colorScheme.error,
                      fontSize: 12,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              AppButton(
                label: 'Create account',
                isLoading: _isLoading,
                onPressed: _isBusy ? null : _submit,
              ),
              const SizedBox(height: 20),
              const OrDivider(),
              const SizedBox(height: 20),
              GoogleButton(
                label: 'Sign up with Google',
                isLoading: _isGoogleLoading,
                onPressed: _isBusy ? null : _signUpWithGoogle,
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account?',
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: context.mutedText),
                  ),
                  TextButton(
                    onPressed: _isBusy ? null : () => context.go(Routes.login),
                    child: const Text('Sign in'),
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
