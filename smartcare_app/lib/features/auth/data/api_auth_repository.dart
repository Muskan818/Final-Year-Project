import 'package:dio/dio.dart';

import '../../../core/network/api_client.dart';
import '../../../core/storage/session_storage.dart';
import '../domain/auth_exception.dart';
import '../domain/auth_session.dart';
import '../domain/user_role.dart';
import 'auth_repository.dart';

/// [AuthRepository] that talks to the FastAPI backend.
class ApiAuthRepository implements AuthRepository {
  /// Creates the repository.
  ApiAuthRepository(this._dio, this._storage);

  final Dio _dio;
  final SessionStorage _storage;

  @override
  Future<AuthSession> login({
    required String email,
    required String password,
  }) {
    return _authenticate('/auth/login', {
      'email': email,
      'password': password,
    });
  }

  @override
  Future<AuthSession> register({
    required String fullName,
    required String email,
    required String password,
    required UserRole role,
  }) {
    return _authenticate('/auth/register', {
      'full_name': fullName,
      'email': email,
      'password': password,
      'role': role.apiValue,
    });
  }

  /// Revokes the refresh token on the server.
  ///
  /// Failures are ignored so that signing out always works offline.
  @override
  Future<void> logout() async {
    final session = await _storage.read();
    if (session == null) return;
    try {
      await _dio.post<void>(
        '/auth/logout',
        data: {'refresh_token': session.refreshToken},
      );
    } on DioException {
      // The token will expire by itself.
    }
  }

  @override
  Future<AuthSession> loginWithGoogle() async {
    throw const AuthException('Google sign-in is not available yet.');
  }

  @override
  Future<void> requestPasswordReset({required String email}) async {
    throw const AuthException('Password reset is not available yet.');
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    throw const AuthException('Password reset is not available yet.');
  }

  /// Sends [body] to [path] and builds a session from the reply.
  Future<AuthSession> _authenticate(
    String path,
    Map<String, String> body,
  ) async {
    try {
      final response =
          await _dio.post<Map<String, dynamic>>(path, data: body);
      final data = response.data!;
      final user = data['user'] as Map<String, dynamic>;
      return AuthSession(
        userId: user['id'] as String,
        fullName: user['full_name'] as String,
        email: user['email'] as String,
        role: UserRole.fromApi(user['role'] as String),
        accessToken: data['access_token'] as String,
        refreshToken: data['refresh_token'] as String,
      );
    } on DioException catch (error) {
      throw AuthException(apiErrorMessage(error));
    }
  }
}
