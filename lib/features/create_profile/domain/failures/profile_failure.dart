/// Domain-level failures for the Create Profile feature.
sealed class ProfileFailure {
  const ProfileFailure();
}

/// The full name field is empty or too short.
final class InvalidNameFailure extends ProfileFailure {
  const InvalidNameFailure(
      {this.message = 'Please enter your full name (min 2 characters).'});
  final String message;
}

/// The email entered is not a valid email address.
final class InvalidEmailFailure extends ProfileFailure {
  const InvalidEmailFailure(
      {this.message = 'Please enter a valid email address.'});
  final String message;
}

/// A server or network error occurred while saving the profile.
final class ProfileServerFailure extends ProfileFailure {
  const ProfileServerFailure(
      {this.message = 'Something went wrong. Please try again.'});
  final String message;
}
