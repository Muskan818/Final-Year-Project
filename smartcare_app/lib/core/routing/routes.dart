import '../../features/auth/domain/user_role.dart';

/// Central list of every route path in the app.
///
/// Always navigate with these constants instead of typing strings, so a typo
/// becomes a compile error instead of a runtime "page not found".
///
/// ```dart
/// context.go(Routes.login);
/// context.push(Routes.forgotPassword);
/// ```
abstract final class Routes {
  /// First-run branded splash. Only shown to users who have never signed in.
  static const String splash = '/splash';

  /// First-run onboarding carousel. Only shown to users who have never signed in.
  static const String onboarding = '/onboarding';

  /// Email/password and Google sign-in.
  static const String login = '/login';

  /// New account registration.
  static const String register = '/register';

  /// Step 1 of password recovery: request a reset code.
  static const String forgotPassword = '/forgot-password';

  /// Step 2 of password recovery: enter the code and a new password.
  /// Expects an `email` query parameter, e.g. `/reset-password?email=a@b.com`.
  static const String resetPassword = '/reset-password';

  /// Home of a signed-in patient.
  static const String patientHome = '/patient';

  /// The patient's profile tab.
  static const String patientProfile = '/patient/profile';

  /// Home of a signed-in family member / caregiver.
  static const String caregiverHome = '/caregiver';

  /// Home of a signed-in doctor / healthcare viewer.
  static const String viewerHome = '/viewer';

  /// Home of a signed-in administrator.
  static const String adminHome = '/admin';

  /// Screens a signed-out user may always open.
  static const Set<String> _authFlow = {
    login,
    register,
    forgotPassword,
    resetPassword,
  };

  /// Every role-specific home route.
  static const Set<String> _roleHomes = {
    patientHome,
    caregiverHome,
    viewerHome,
    adminHome,
  };

  /// Returns true if [location] is part of the sign-in / registration /
  /// password-recovery flow.
  static bool isAuthFlow(String location) => _authFlow.contains(location);

  /// Returns true if [location] is one of the role home screens.
  static bool isRoleHome(String location) => _roleHomes.contains(location);

  /// Returns true if only patients may open [location].
  static bool isPatientArea(String location) =>
      location == patientHome || location.startsWith('$patientHome/');

  /// Returns the home route that belongs to [role].
  static String homeFor(UserRole role) {
    return switch (role) {
      UserRole.patient => patientHome,
      UserRole.caregiver => caregiverHome,
      UserRole.healthcareViewer => viewerHome,
      UserRole.admin => adminHome,
    };
  }
}
