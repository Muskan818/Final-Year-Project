import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/storage/app_preferences.dart';
import '../../../../core/storage/session_storage.dart';
import '../../data/auth_providers.dart';
import '../../domain/auth_session.dart';
import '../../domain/user_role.dart';

/// Holds the current [AuthSession] for the whole app.
///
/// - `AsyncLoading`  -> the saved session is still being restored at startup.
/// - `AsyncData(null)` -> signed out.
/// - `AsyncData(session)` -> signed in.
///
/// The router watches this provider and redirects automatically, so after
/// calling [signIn], [register] or [signOut] the screens do not navigate by
/// themselves.
///
/// Important: the methods deliberately do NOT set `AsyncLoading` while a
/// request is running. The router treats loading as "restoring session" and
/// would bounce the user to the splash. Screens keep their own `isLoading`
/// flag for buttons instead.
class AuthController extends AsyncNotifier<AuthSession?> {
  /// Restores the saved session from secure storage when the app starts.
  @override
  Future<AuthSession?> build() {
    // The API client reports here when the server has ended the session.
    ref.listen(
      sessionExpiryProvider,
      (previous, next) => state = const AsyncData(null),
    );
    return ref.read(sessionStorageProvider).read();
  }

  /// Signs in with [email] and [password].
  ///
  /// Throws `AuthException` if the credentials are rejected.
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    final session = await ref
        .read(authRepositoryProvider)
        .login(email: email, password: password);
    await _startSession(session);
  }

  /// Creates an account with the chosen [role] and signs the user in.
  ///
  /// Throws `AuthException` if registration is rejected.
  Future<void> register({
    required String fullName,
    required String email,
    required String password,
    required UserRole role,
  }) async {
    final session = await ref.read(authRepositoryProvider).register(
          fullName: fullName,
          email: email,
          password: password,
          role: role,
        );
    await _startSession(session);
  }

  /// Signs in (or registers) using a Google account.
  Future<void> signInWithGoogle() async {
    final session = await ref.read(authRepositoryProvider).loginWithGoogle();
    await _startSession(session);
  }

  /// Signs out and deletes the saved session from the device.
  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).logout();
    await ref.read(sessionStorageProvider).clear();
    state = const AsyncData(null);
  }

  /// Saves [session], marks first-run screens as finished (so splash and
  /// onboarding never appear again) and publishes the new state.
  Future<void> _startSession(AuthSession session) async {
    await ref.read(sessionStorageProvider).save(session);
    await ref.read(appPreferencesProvider).markIntroCompleted();
    state = AsyncData(session);
  }
}

/// Provides the [AuthController].
///
/// ```dart
/// final session = ref.watch(authControllerProvider).value;
/// await ref.read(authControllerProvider.notifier).signOut();
/// ```
final authControllerProvider =
    AsyncNotifierProvider<AuthController, AuthSession?>(AuthController.new);
