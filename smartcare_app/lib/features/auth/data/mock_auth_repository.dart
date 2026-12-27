import '../domain/auth_exception.dart';
import '../domain/auth_session.dart';
import '../domain/user_role.dart';
import 'auth_repository.dart';

/// A fake [AuthRepository] so the screens work before the backend exists.
///
/// Demo rules (for testing only):
/// - Any valid email + password signs in as a patient.
/// - An email starting with `caregiver`, `doctor` or `admin` signs in with
///   that role, so you can test role-based navigation.
/// - An email containing `fail` is rejected as incorrect credentials.
/// - Registration is rejected for emails starting with `taken`.
/// - The password-reset code is always `123456`.
class MockAuthRepository implements AuthRepository {
  /// Simulated network delay so loading states are visible.
  static const Duration _latency = Duration(milliseconds: 900);

  /// The only code the mock accepts during password reset.
  static const String demoResetCode = '123456';

  @override
  Future<AuthSession> login({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(_latency);
    if (email.toLowerCase().contains('fail')) {
      throw const AuthException('Incorrect email or password.');
    }
    return _buildSession(email: email, role: _roleFromEmail(email));
  }

  @override
  Future<AuthSession> register({
    required String fullName,
    required String email,
    required String password,
    required UserRole role,
  }) async {
    await Future<void>.delayed(_latency);
    if (email.toLowerCase().startsWith('taken')) {
      throw const AuthException('An account with this email already exists.');
    }
    return _buildSession(email: email, role: role, fullName: fullName);
  }

  @override
  Future<void> logout() async {}

  @override
  Future<AuthSession> loginWithGoogle() async {
    await Future<void>.delayed(_latency);
    return _buildSession(
      email: 'google.user@example.com',
      role: UserRole.patient,
      fullName: 'Google User',
    );
  }

  @override
  Future<void> requestPasswordReset({required String email}) async {
    await Future<void>.delayed(_latency);
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    await Future<void>.delayed(_latency);
    if (code != demoResetCode) {
      throw const AuthException('The code is incorrect or has expired.');
    }
  }

  /// Picks a demo role from the start of [email].
  UserRole _roleFromEmail(String email) {
    final value = email.toLowerCase();
    if (value.startsWith('caregiver')) return UserRole.caregiver;
    if (value.startsWith('doctor')) return UserRole.healthcareViewer;
    if (value.startsWith('admin')) return UserRole.admin;
    return UserRole.patient;
  }

  /// Builds a fake session with placeholder tokens.
  AuthSession _buildSession({
    required String email,
    required UserRole role,
    String? fullName,
  }) {
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final localPart = email.split('@').first;
    final fallbackName = localPart.isEmpty
        ? 'SmartCare User'
        : localPart[0].toUpperCase() + localPart.substring(1);

    return AuthSession(
      userId: 'mock-user-$stamp',
      fullName: fullName ?? fallbackName,
      email: email,
      role: role,
      accessToken: 'mock-access-$stamp',
      refreshToken: 'mock-refresh-$stamp',
    );
  }
}
