/// An error that is safe to show directly to the user, such as
/// "Incorrect email or password."
///
/// Repositories throw this for expected failures. Anything else is treated as
/// an unexpected error and replaced with a generic message by
/// [authErrorMessage].
class AuthException implements Exception {
  /// Creates an exception carrying a user-friendly [message].
  const AuthException(this.message);

  /// Text that can be shown in a snackbar or banner.
  final String message;

  @override
  String toString() => 'AuthException: $message';
}

/// Converts any thrown [error] into text suitable for the user.
///
/// [AuthException] messages are shown as-is. Unknown errors (network
/// failures, bugs) become a generic message so internal details never leak
/// into the UI.
String authErrorMessage(Object error) {
  if (error is AuthException) return error.message;
  return 'Something went wrong. Please try again.';
}
