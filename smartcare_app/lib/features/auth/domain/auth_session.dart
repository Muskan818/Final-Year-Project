import 'user_role.dart';

/// An authenticated user's session: who they are and the tokens that prove it.
///
/// Instances are immutable. Persist them only with `SessionStorage`.
class AuthSession {
  /// Creates a session.
  const AuthSession({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.role,
    required this.accessToken,
    required this.refreshToken,
  });

  /// Rebuilds a session from the map produced by [toJson].
  factory AuthSession.fromJson(Map<String, dynamic> json) {
    return AuthSession(
      userId: json['user_id'] as String,
      fullName: json['full_name'] as String,
      email: json['email'] as String,
      role: UserRole.fromApi(json['role'] as String),
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String,
    );
  }

  /// Server-side UUID of the user.
  final String userId;

  /// The user's display name.
  final String fullName;

  /// The user's email address.
  final String email;

  /// The user's role, which decides their home screen.
  final UserRole role;

  /// Short-lived JWT sent with every API request.
  final String accessToken;

  /// Long-lived token used to obtain a new [accessToken].
  final String refreshToken;

  /// Converts this session to a JSON-encodable map.
  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'full_name': fullName,
      'email': email,
      'role': role.apiValue,
      'access_token': accessToken,
      'refresh_token': refreshToken,
    };
  }
}
