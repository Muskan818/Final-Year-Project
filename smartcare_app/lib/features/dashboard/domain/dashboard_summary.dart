/// One upcoming appointment shown on the dashboard.
class UpcomingAppointment {
  /// Creates an appointment summary.
  const UpcomingAppointment({
    required this.title,
    required this.scheduledAt,
    this.doctorName,
  });

  /// Builds it from the API reply, converted to the phone's local time.
  factory UpcomingAppointment.fromJson(Map<String, dynamic> json) {
    return UpcomingAppointment(
      title: json['title'] as String,
      doctorName: json['doctor_name'] as String?,
      scheduledAt: DateTime.parse(json['scheduled_at'] as String).toLocal(),
    );
  }

  /// What the appointment is for.
  final String title;

  /// Who it is with.
  final String? doctorName;

  /// When it starts.
  final DateTime scheduledAt;
}

/// Everything the patient dashboard shows.
class DashboardSummary {
  /// Creates a summary.
  const DashboardSummary({
    required this.activeMedicines,
    required this.activeConditions,
    required this.upcomingCount,
    required this.upcoming,
    required this.profileComplete,
  });

  /// Builds it from the API reply.
  factory DashboardSummary.fromJson(Map<String, dynamic> json) {
    return DashboardSummary(
      activeMedicines: json['active_medicines'] as int,
      activeConditions: json['active_conditions'] as int,
      upcomingCount: json['upcoming_appointment_count'] as int,
      upcoming: (json['upcoming_appointments'] as List<dynamic>)
          .map((item) =>
              UpcomingAppointment.fromJson(item as Map<String, dynamic>))
          .toList(),
      profileComplete: json['profile_complete'] as bool,
    );
  }

  /// Medicines currently being taken.
  final int activeMedicines;

  /// Conditions marked active.
  final int activeConditions;

  /// All future appointments.
  final int upcomingCount;

  /// The next few appointments.
  final List<UpcomingAppointment> upcoming;

  /// Whether birth date, blood group and phone are filled in.
  final bool profileComplete;
}
