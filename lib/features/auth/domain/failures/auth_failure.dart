/// Domain-level failures for the authentication feature.
/// Use sealed classes so the UI can exhaustively switch on failures.
sealed class AuthFailure {
  const AuthFailure();
}

/// The phone number entered by the user is not valid.
final class InvalidPhoneFailure extends AuthFailure {
  const InvalidPhoneFailure({this.message = 'Enter valid 10 digit mobile number'});
  final String message;
}

/// A network or server error occurred while sending / verifying OTP.
final class ServerFailure extends AuthFailure {
  const ServerFailure({this.message = 'Something went wrong. Please try again.'});
  final String message;
}

/// The OTP entered by the user does not match.
final class InvalidOtpFailure extends AuthFailure {
  const InvalidOtpFailure({this.message = 'The OTP you entered is incorrect.'});
  final String message;
}

/// The OTP session has expired.
final class OtpExpiredFailure extends AuthFailure {
  const OtpExpiredFailure({this.message = 'OTP expired. Please request a new one.'});
  final String message;
}
