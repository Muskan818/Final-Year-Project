import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth_repository.dart';
import 'mock_auth_repository.dart';

/// Provides the [AuthRepository] used by the whole app.
///
/// TODO: when the FastAPI auth endpoints are ready, return an
/// `ApiAuthRepository` here instead of the mock.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return MockAuthRepository();
});
