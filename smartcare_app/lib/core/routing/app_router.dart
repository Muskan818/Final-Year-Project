import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/domain/user_role.dart';
import '../../features/auth/presentation/controllers/auth_controller.dart';
import '../../features/auth/presentation/screens/create_account_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/reset_password_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/dashboard/presentation/patient_dashboard_screen.dart';
import '../../features/dashboard/presentation/role_home_placeholder.dart';
import '../../features/patient/presentation/patient_shell.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../storage/app_preferences.dart';
import 'routes.dart';

/// Bridges Riverpod and go_router.
///
/// go_router re-runs its `redirect` whenever its `refreshListenable` fires.
/// [ChangeNotifier.notifyListeners] is protected, so this tiny wrapper exposes
/// a public [notify] method that the router provider can call whenever the
/// authentication state changes.
class _RouterRefresh extends ChangeNotifier {
  /// Tells go_router to evaluate its redirect rules again.
  void notify() => notifyListeners();
}

/// Provides the application's [GoRouter].
///
/// The router redirects automatically whenever the auth state changes, so
/// screens never navigate manually after sign-in or sign-out.
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _RouterRefresh();

  ref.listen(authControllerProvider, (previous, next) => refresh.notify());
  ref.onDispose(refresh.dispose);

  final router = GoRouter(
    initialLocation: Routes.splash,
    refreshListenable: refresh,
    redirect: (context, state) => _redirect(ref, state.matchedLocation),
    routes: [
      GoRoute(
        path: Routes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: Routes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: Routes.register,
        builder: (context, state) => const CreateAccountScreen(),
      ),
      GoRoute(
        path: Routes.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: Routes.resetPassword,
        builder: (context, state) => ResetPasswordScreen(
          email: state.uri.queryParameters['email'] ?? '',
        ),
      ),
      // Placeholders until each role's real dashboard is built.
      // Patient screens share a bottom navigation bar.
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            PatientShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.patientHome,
                builder: (context, state) => const PatientDashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.patientProfile,
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: Routes.caregiverHome,
        builder: (context, state) =>
            const RoleHomePlaceholder(role: UserRole.caregiver),
      ),
      GoRoute(
        path: Routes.viewerHome,
        builder: (context, state) =>
            const RoleHomePlaceholder(role: UserRole.healthcareViewer),
      ),
      GoRoute(
        path: Routes.adminHome,
        builder: (context, state) =>
            const RoleHomePlaceholder(role: UserRole.admin),
      ),
    ],
  );

  ref.onDispose(router.dispose);
  return router;
});

/// Decides where the user must be, based on session and first-run state.
///
/// Rules, in order:
/// 1. While the saved session is still being restored, stay on the splash.
/// 2. Signed-in users never see splash, onboarding or auth screens, and can
///    only open the home screen of their own role.
/// 3. Signed-out users can always open the auth-flow screens.
/// 4. Signed-out users who have never signed in see splash and onboarding.
/// 5. Signed-out users who have signed in before go straight to login.
///
/// Returns the path to redirect to, or `null` to stay on [location].
String? _redirect(Ref ref, String location) {
  final auth = ref.read(authControllerProvider);
  final introCompleted = ref.read(appPreferencesProvider).hasCompletedIntro;

  if (auth.isLoading) {
    return location == Routes.splash ? null : Routes.splash;
  }

  final session = auth.maybeWhen(data: (value) => value, orElse: () => null);

  if (session != null) {
    final home = Routes.homeFor(session.role);
    final isPublic = location == Routes.splash ||
        location == Routes.onboarding ||
        Routes.isAuthFlow(location);
    if (isPublic) return home;
    if (Routes.isRoleHome(location) && location != home) return home;
    if (Routes.isPatientArea(location) && session.role != UserRole.patient) {
      return home;
    }
    return null;
  }

  if (Routes.isAuthFlow(location)) return null;

  if (!introCompleted) {
    final isIntro =
        location == Routes.splash || location == Routes.onboarding;
    return isIntro ? null : Routes.splash;
  }

  return Routes.login;
}
