import '../../data/external/wrg_response.dart';

typedef Validator = String? Function(String? value);

/// Returns an error message if [value] is null or empty.
String? emptyValidation(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'This field must not be empty.';
  }
  return null;
}

/// Runs [validators] in order and returns the first error message found.
String? multiValidator(String? value, List<Validator> validators) {
  for (final validator in validators) {
    final message = validator(value);
    if (message != null) return message;
  }
  return null;
}

/// Validates an email address format.
String? validateEmail(String? email) {
  if (email == null || email.trim().isEmpty) {
    return 'Please enter your email address.';
  }
  final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  if (emailRegex.hasMatch(email.trim())) return null;
  return 'Please enter a valid email address.';
}

/// Validates password strength.
String? validatePassword(String? password) {
  if (password == null || password.isEmpty) {
    return 'Please enter your password.';
  }
  if (password.length < 8) {
    return 'Password must be at least 8 characters long.';
  }
  if (!RegExp(r'(?=.*[A-Z])').hasMatch(password)) {
    return 'Password must contain at least one uppercase letter.';
  }
  if (!RegExp(r'(?=.*\d)').hasMatch(password)) {
    return 'Password must contain at least one digit.';
  }
  if (!RegExp(r'(?=.*[!@#$%^&*])').hasMatch(password)) {
    return 'Password must contain at least one special character (!@#\$%^&*).';
  }
  return null;
}

/// Validates that [confirmPasswordValue] matches [password].
String? confirmPassword(String? password, String? confirmPasswordValue) {
  if (confirmPasswordValue != password) {
    return "Passwords don't match.";
  }
  return null;
}

/// Checks if [error] contains a field-level validation message for [fieldKey].
String? apiErrorValidation(ApiError? error, String fieldKey) {
  if (error == null || error.details == null) return null;
  for (final fieldError in error.details!) {
    if (fieldError.path.contains(fieldKey)) {
      return fieldError.message;
    }
  }
  return null;
}
