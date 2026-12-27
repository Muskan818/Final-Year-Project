import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../auth/presentation/controllers/auth_controller.dart';
import '../domain/patient_profile.dart';

/// Loads and saves the patient's profile.
class ProfileRepository {
  /// Creates the repository.
  ProfileRepository(this._dio);

  final Dio _dio;

  /// Downloads the profile.
  Future<PatientProfile> fetch() async {
    final response =
        await _dio.get<Map<String, dynamic>>('/patient/profile');
    return PatientProfile.fromJson(response.data!);
  }

  /// Saves [profile] on the server.
  Future<void> update(PatientProfile profile) async {
    await _dio.put<void>('/patient/profile', data: profile.toUpdateJson());
  }
}

/// Provides [ProfileRepository].
final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository(ref.watch(apiClientProvider));
});

/// The signed-in patient's profile.
///
/// It reloads when a different user signs in, so data never carries over
/// between accounts.
final profileProvider = FutureProvider.autoDispose<PatientProfile>(
  (ref) {
    ref.watch(authControllerProvider.select((auth) => auth.value?.userId));
    return ref.watch(profileRepositoryProvider).fetch();
  },
  // Show the error with a retry button instead of retrying silently.
  retry: (retryCount, error) => null,
);
