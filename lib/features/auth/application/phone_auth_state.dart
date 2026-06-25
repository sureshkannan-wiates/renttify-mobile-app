import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/data_source/auth_data_source_impl.dart';
import '../domain/failures/auth_failure.dart';

part 'phone_auth_state.freezed.dart';
part 'phone_auth_state.g.dart';

// ─────────────────────────────────────────────────────────────────────────────
// State model
// ─────────────────────────────────────────────────────────────────────────────

@freezed
class PhoneAuthState with _$PhoneAuthState {
  const factory PhoneAuthState({
    @Default('') String phoneNumber,
    @Default(CountryInfo.india) CountryInfo selectedCountry,
    @Default(false) bool isLoading,
    AuthFailure? failure,
  }) = _PhoneAuthState;

  const PhoneAuthState._();

  /// True when the phone number is exactly 10 digits (India default).
  bool get isPhoneValid => phoneNumber.length == selectedCountry.digitCount &&
      RegExp(r'^\d+$').hasMatch(phoneNumber);
}

// ─────────────────────────────────────────────────────────────────────────────
// Country model (embedded here for simplicity — UI-only scope)
// ─────────────────────────────────────────────────────────────────────────────

@freezed
class CountryInfo with _$CountryInfo {
  const factory CountryInfo({
    required String name,
    required String dialCode,
    required String flag,
    required int digitCount,
  }) = _CountryInfo;

  static const CountryInfo india = CountryInfo(
    name: 'India',
    dialCode: '+91',
    flag: '🇮🇳',
    digitCount: 10,
  );

  static const List<CountryInfo> all = [
    india,
    CountryInfo(name: 'United States', dialCode: '+1', flag: '🇺🇸', digitCount: 10),
    CountryInfo(name: 'United Kingdom', dialCode: '+44', flag: '🇬🇧', digitCount: 10),
    CountryInfo(name: 'United Arab Emirates', dialCode: '+971', flag: '🇦🇪', digitCount: 9),
    CountryInfo(name: 'Singapore', dialCode: '+65', flag: '🇸🇬', digitCount: 8),
    CountryInfo(name: 'Australia', dialCode: '+61', flag: '🇦🇺', digitCount: 9),
    CountryInfo(name: 'Canada', dialCode: '+1', flag: '🇨🇦', digitCount: 10),
    CountryInfo(name: 'Germany', dialCode: '+49', flag: '🇩🇪', digitCount: 10),
    CountryInfo(name: 'France', dialCode: '+33', flag: '🇫🇷', digitCount: 9),
    CountryInfo(name: 'Japan', dialCode: '+81', flag: '🇯🇵', digitCount: 10),
  ];
}

// ─────────────────────────────────────────────────────────────────────────────
// Notifier
// ─────────────────────────────────────────────────────────────────────────────

@riverpod
class PhoneAuthNotifier extends _$PhoneAuthNotifier {
  @override
  PhoneAuthState build() => const PhoneAuthState();

  void onPhoneChanged(String value) {
    state = state.copyWith(
      phoneNumber: value,
      failure: null,
    );
  }

  void onCountryChanged(CountryInfo country) {
    state = state.copyWith(
      selectedCountry: country,
      phoneNumber: '',
      failure: null,
    );
  }

  /// Calls the mock/real remote API to send OTP.
  Future<void> sendOtp() async {
    if (!state.isPhoneValid) {
      state = state.copyWith(
        failure: const InvalidPhoneFailure(),
      );
      return;
    }

    state = state.copyWith(isLoading: true, failure: null);

    final response = await ref.read(authDataSourceProvider).sendOtp(
          phoneNumber: state.phoneNumber,
          countryCode: state.selectedCountry.dialCode,
        );

    if (response.isSuccess) {
      state = state.copyWith(isLoading: false);
    } else {
      state = state.copyWith(
        isLoading: false,
        failure: ServerFailure(
          message: response.error?.message ?? 'Failed to send OTP. Please try again.',
        ),
      );
    }
  }

  void clearFailure() {
    state = state.copyWith(failure: null);
  }
}
