import 'package:freezed_annotation/freezed_annotation.dart';

part 'phone_auth_entity.freezed.dart';

/// Holds the user's phone number and selected country code used
/// to initiate OTP-based authentication.
@freezed
class PhoneAuthEntity with _$PhoneAuthEntity {
  const factory PhoneAuthEntity({
    required String phoneNumber,
    required String countryCode,
    required String countryFlag,
    required String countryName,
  }) = _PhoneAuthEntity;
}
