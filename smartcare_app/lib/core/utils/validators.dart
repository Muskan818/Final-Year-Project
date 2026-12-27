/// Reusable form validators. Each returns an error message, or null if valid.
abstract final class Validators {
  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) return 'This field is required';
    return null;
  }

  /// Required validator with a field name: `Validators.requiredField('Name')`.
  static String? Function(String?) requiredField(String name) {
    return (value) {
      if (value == null || value.trim().isEmpty) return '$name is required';
      return null;
    };
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email is required';
    final regex = RegExp(r'^[\w.+-]+@([\w-]+\.)+[\w-]{2,}$');
    if (!regex.hasMatch(value.trim())) return 'Enter a valid email address';
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Use at least 8 characters';
    if (!RegExp(r'[A-Za-z]').hasMatch(value) ||
        !RegExp(r'\d').hasMatch(value)) {
      return 'Include at least one letter and one number';
    }
    return null;
  }

  /// Confirm-password validator: `Validators.matches(() => passwordController.text)`.
  static String? Function(String?) matches(
    String Function() other, [
    String message = 'Passwords do not match',
  ]) {
    return (value) {
      if (value == null || value.isEmpty) return 'Please confirm your password';
      if (value != other()) return message;
      return null;
    };
  }

  static String? Function(String?) minLength(int length) {
    return (value) {
      if (value == null || value.trim().length < length) {
        return 'Enter at least $length characters';
      }
      return null;
    };
  }

  static String? amount(String? value) {
    if (value == null || value.trim().isEmpty) return 'Amount is required';
    final parsed = double.tryParse(value.trim());
    if (parsed == null || parsed < 0) return 'Enter a valid amount';
    return null;
  }

  /// Run several validators in order and return the first error.
  static String? Function(String?) compose(
    List<String? Function(String?)> validators,
  ) {
    return (value) {
      for (final validator in validators) {
        final error = validator(value);
        if (error != null) return error;
      }
      return null;
    };
  }
}
