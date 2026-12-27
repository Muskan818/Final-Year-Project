import '../domain/auth_session.dart';
import '../domain/user_role.dart';

/// Contract for everything the app needs from the authentication backend.
///
/// The UI depends only on this interface. Today it is implemented by
/// `MockAuthRepository`; when the FastAPI endpoints exist, create an
/// `ApiAuthRepository` implementing this interface and swap it in
/// `auth_providers.dart`. No screen code needs to change.
///
/// Implementations throw `AuthException` for expected failures.
abstract interface class AuthRepository {
  /// Signs in with [email] and [password] and returns the new session.
  Future<AuthSession> login({
    required String email,
    required String password,
  });

  /// Creates an account and returns the signed-in session.
  Future<AuthSession> register({
    required String fullName,
    required String email,
    required String password,
    required UserRole role,
  });

  /// Ends the session on the server.
  Future<void> logout();

  /// Signs in (or registers) with a Google account.
  Future<AuthSession> loginWithGoogle();

  /// Sends a password-reset code to [email].
  ///
  /// Must complete successfully even if no account exists for [email], so the
  /// response never reveals which emails are registered.
  Future<void> requestPasswordReset({required String email});

  /// Sets [newPassword] for [email] if [code] is valid.
  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  });
}
