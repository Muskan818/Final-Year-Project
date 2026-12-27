import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/widgets.dart';
import '../../auth/presentation/controllers/auth_controller.dart';
import '../data/dashboard_repository.dart';
import '../domain/dashboard_summary.dart';

/// "Home" tab of a patient: counts, reminders and upcoming appointments.
class PatientDashboardScreen extends ConsumerWidget {
  /// Creates the screen.
  const PatientDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(authControllerProvider).value?.fullName ?? '';

    return Scaffold(
      appBar: AppBar(title: Text('Hello, ${name.split(' ').first}')),
      body: AsyncValueView<DashboardSummary>(
        value: ref.watch(dashboardProvider),
        onRetry: () => ref.invalidate(dashboardProvider),
        data: (summary) => RefreshIndicator(
          onRefresh: () => ref.refresh(dashboardProvider.future),
          child: _DashboardBody(summary: summary),
        ),
      ),
    );
  }
}

/// The scrollable content of the dashboard.
class _DashboardBody extends StatelessWidget {
  /// Creates the content for [summary].
  const _DashboardBody({required this.summary});

  /// The data to show.
  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      children: [
        if (!summary.profileComplete) ...[
          AppListCard(
            leadingIcon: Icons.person_outline_rounded,
            title: 'Complete your profile',
            subtitle: 'Add your birth date, blood group and phone',
            onTap: () => context.go(Routes.patientProfile),
          ),
          const SizedBox(height: 16),
        ],
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.medication_rounded,
                iconColor: AppColors.medicine,
                value: '${summary.activeMedicines}',
                label: 'Medicines',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: StatCard(
                icon: Icons.event_rounded,
                iconColor: AppColors.appointment,
                value: '${summary.upcomingCount}',
                label: 'Appointments',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: StatCard(
                icon: Icons.monitor_heart_rounded,
                iconColor: AppColors.condition,
                value: '${summary.activeConditions}',
                label: 'Conditions',
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const SectionHeader(title: 'Upcoming appointments'),
        if (summary.upcoming.isEmpty)
          const AppCard(child: Text('No upcoming appointments.'))
        else
          for (final appointment in summary.upcoming)
            AppListCard(
              margin: const EdgeInsets.only(bottom: 10),
              leadingIcon: Icons.event_rounded,
              iconColor: AppColors.appointment,
              title: appointment.title,
              subtitle: [
                DateFormat('d MMM y, h:mm a').format(appointment.scheduledAt),
                if (appointment.doctorName != null) appointment.doctorName!,
              ].join(' · '),
            ),
      ],
    );
  }
}
