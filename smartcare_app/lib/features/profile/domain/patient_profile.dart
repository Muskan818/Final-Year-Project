/// The signed-in patient's personal details.
class PatientProfile {
  /// Creates a profile.
  const PatientProfile({
    required this.fullName,
    required this.email,
    this.dateOfBirth,
    this.gender,
    this.bloodGroup,
    this.phone,
    this.address,
    this.emergencyContactName,
    this.emergencyContactPhone,
    this.allergies,
  });

  /// Builds a profile from the API reply.
  factory PatientProfile.fromJson(Map<String, dynamic> json) {
    final birth = json['date_of_birth'] as String?;
    return PatientProfile(
      fullName: json['full_name'] as String,
      email: json['email'] as String,
      dateOfBirth: birth == null ? null : DateTime.parse(birth),
      gender: json['gender'] as String?,
      bloodGroup: json['blood_group'] as String?,
      phone: json['phone'] as String?,
      address: json['address'] as String?,
      emergencyContactName: json['emergency_contact_name'] as String?,
      emergencyContactPhone: json['emergency_contact_phone'] as String?,
      allergies: json['allergies'] as String?,
    );
  }

  /// Display name.
  final String fullName;

  /// Sign-in email (read only).
  final String email;

  /// Birth date.
  final DateTime? dateOfBirth;

  /// `female`, `male` or `other`.
  final String? gender;

  /// For example `O+`.
  final String? bloodGroup;

  /// Phone number.
  final String? phone;

  /// Home address.
  final String? address;

  /// Who to call in an emergency.
  final String? emergencyContactName;

  /// Their phone number.
  final String? emergencyContactPhone;

  /// Known allergies.
  final String? allergies;

  /// Converts the editable fields into the API request body.
  Map<String, dynamic> toUpdateJson() {
    return {
      'full_name': fullName,
      'date_of_birth': dateOfBirth?.toIso8601String().substring(0, 10),
      'gender': gender,
      'blood_group': bloodGroup,
      'phone': phone,
      'address': address,
      'emergency_contact_name': emergencyContactName,
      'emergency_contact_phone': emergencyContactPhone,
      'allergies': allergies,
    };
  }
}
