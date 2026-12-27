import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/domain/auth_session.dart';
import '../config/api_config.dart';
import '../storage/session_storage.dart';

/// Counts how many times the server has ended the session.
///
/// The API client increases it and the auth controller listens to it, so the
/// client never needs to depend on the controller.
class SessionExpiry extends Notifier<int> {
  /// Starts at zero.
  @override
  int build() => 0;

  /// Announces that the saved session is no longer valid.
  void expire() => state++;
}

/// Provides [SessionExpiry].
final sessionExpiryProvider =
    NotifierProvider<SessionExpiry, int>(SessionExpiry.new);

/// Creates a Dio instance with the app's base URL and timeouts.
Dio _createDio() {
  return Dio(
    BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );
}

/// Provides the HTTP client used by every repository.
///
/// It adds the access token to each request. When the token has expired it
/// renews it once and repeats the request.
final apiClientProvider = Provider<Dio>((ref) {
  final dio = _createDio();
  dio.interceptors.add(
    _AuthInterceptor(
      storage: ref.read(sessionStorageProvider),
      onExpired: () => ref.read(sessionExpiryProvider.notifier).expire(),
    ),
  );
  ref.onDispose(dio.close);
  return dio;
});

/// Attaches tokens to requests and refreshes them after a 401 reply.
class _AuthInterceptor extends Interceptor {
  /// Creates the interceptor.
  _AuthInterceptor({required this.storage, required this.onExpired});

  /// Where the tokens are kept.
  final SessionStorage storage;

  /// Called when the user must sign in again.
  final void Function() onExpired;

  /// A separate client without this interceptor, to avoid loops.
  final Dio _plain = _createDio();

  /// The refresh in progress, shared so parallel requests refresh only once.
  Future<String?>? _refreshing;

  /// Adds the `Authorization` header, except on the auth endpoints.
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!options.path.startsWith('/auth/')) {
      final session = await storage.read();
      if (session != null) {
        options.headers['Authorization'] = 'Bearer ${session.accessToken}';
      }
    }
    handler.next(options);
  }

  /// On 401, renews the access token and retries the request once.
  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;
    if (err.response?.statusCode != 401 || request.path.startsWith('/auth/')) {
      return handler.next(err);
    }
    try {
      final token = await (_refreshing ??= _refresh());
      if (token == null) return handler.next(err);
      request.headers['Authorization'] = 'Bearer $token';
      handler.resolve(await _plain.fetch<dynamic>(request));
    } on DioException catch (error) {
      handler.next(error);
    }
  }

  /// Exchanges the refresh token for new tokens and saves them.
  ///
  /// Returns the new access token, or `null` if the session has ended.
  Future<String?> _refresh() async {
    try {
      final session = await storage.read();
      if (session == null) return null;
      final response = await _plain.post<Map<String, dynamic>>(
        '/auth/refresh',
        data: {'refresh_token': session.refreshToken},
      );
      final data = response.data!;
      final accessToken = data['access_token'] as String;
      await storage.save(
        AuthSession(
          userId: session.userId,
          fullName: session.fullName,
          email: session.email,
          role: session.role,
          accessToken: accessToken,
          refreshToken: data['refresh_token'] as String,
        ),
      );
      return accessToken;
    } on DioException catch (error) {
      // Only a 401 ends the session; being offline must not sign the user out.
      if (error.response?.statusCode != 401) rethrow;
      await storage.clear();
      onExpired();
      return null;
    } finally {
      _refreshing = null;
    }
  }
}

/// Turns a failed request into a message that is safe to show the user.
String apiErrorMessage(DioException error) {
  if (error.response == null) {
    return 'Cannot reach the server. Check that it is running.';
  }
  final data = error.response!.data;
  if (data is Map && data['detail'] is String) return data['detail'] as String;
  if (error.response!.statusCode == 422) {
    return 'Please check the details you entered.';
  }
  return 'Something went wrong. Please try again.';
}
