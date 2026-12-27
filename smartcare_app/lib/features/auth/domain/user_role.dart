/// The roles a SmartCare account can have.
///
/// The backend remains the source of truth for what each role may access;
/// this enum only drives navigation and labels in the app.
enum UserRole {
  /// Owns and manages personal medical information.
  patient(
    'patient',
    'Patient',
    'Manage my own health, medicines and records',
  ),

  /// Helps look after a patient, within permissions the patient grants.
  caregiver(
    'caregiver',
    'Family / Caregiver',
    'Support a family member with their care',
  ),

  /// Views information a patient approves through QR sharing.
  healthcareViewer(
    'healthcare_viewer',
    'Doctor / Healthcare',
    'View records that patients choose to share with me',
  ),

  /// Manages the SmartCare system. Cannot be selected at registration.
  admin(
    'admin',
    'Administrator',
    'Manage accounts, security and system settings',
  );

  /// Creates a role with its API [apiValue], display [label] and
  /// short [description].
  const UserRole(this.apiValue, this.label, this.description);

  /// The value used for this role in API requests and responses.
  final String apiValue;

  /// Human-readable name shown in the UI.
  final String label;

  /// One-line explanation shown on the role picker.
  final String description;

  /// Roles a person is allowed to choose when creating their own account.
  ///
  /// Administrators are never self-registered.
  static const List<UserRole> selfRegisterRoles = [
    UserRole.patient,
    UserRole.caregiver,
    UserRole.healthcareViewer,
  ];

  /// Converts an API value (such as `"patient"`) into a [UserRole].
  ///
  /// Unknown values fall back to [UserRole.patient], the least-privileged
  /// role that still allows the app to work.
  static UserRole fromApi(String value) {
    return UserRole.values.firstWhere(
      (role) => role.apiValue == value,
      orElse: () => UserRole.patient,
    );
  }
}
