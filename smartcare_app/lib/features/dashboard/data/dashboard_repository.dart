import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../auth/presentation/controllers/auth_controller.dart';
import '../domain/dashboard_summary.dart';

/// The signed-in patient's dashboard data.
///
/// It reloads when a different user signs in.
final dashboardProvider = FutureProvider.autoDispose<DashboardSummary>(
  (ref) async {
    ref.watch(authControllerProvider.select((auth) => auth.value?.userId));
    final response = await ref
        .watch(apiClientProvider)
        .get<Map<String, dynamic>>('/patient/dashboard');
    return DashboardSummary.fromJson(response.data!);
  },
  // Show the error with a retry button instead of retrying silently.
  retry: (retryCount, error) => null,
);
