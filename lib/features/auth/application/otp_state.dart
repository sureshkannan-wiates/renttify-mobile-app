import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/data_source/auth_data_source_impl.dart';
import '../domain/failures/auth_failure.dart';
import 'auth_state.dart';

part 'otp_state.freezed.dart';
part 'otp_state.g.dart';

// ─────────────────────────────────────────────────────────────────────────────
// State model
// ─────────────────────────────────────────────────────────────────────────────

@freezed
class OtpState with _$OtpState {
  const factory OtpState({
    @Default('') String otpValue,
    @Default(false) bool isLoading,
    @Default(false) bool isVerified,
    @Default(30) int resendCountdown,
    @Default(false) bool canResend,
    AuthFailure? failure,
  }) = _OtpState;

  const OtpState._();

  bool get isOtpComplete => otpValue.length == 6;
}

// ─────────────────────────────────────────────────────────────────────────────
// Notifier
// ─────────────────────────────────────────────────────────────────────────────

@riverpod
class OtpNotifier extends _$OtpNotifier {
  @override
  OtpState build() => const OtpState();

  void onOtpChanged(String value) {
    state = state.copyWith(otpValue: value, failure: null);
  }

  void onCountdownTick() {
    if (state.resendCountdown > 0) {
      state = state.copyWith(resendCountdown: state.resendCountdown - 1);
    } else {
      state = state.copyWith(canResend: true);
    }
  }

  /// Verifies the OTP via mock or real remote API.
  Future<void> verifyOtp({
    required String phoneNumber,
    required String countryCode,
  }) async {
    if (!state.isOtpComplete) return;

    state = state.copyWith(isLoading: true, failure: null);

    final response = await ref.read(authDataSourceProvider).verifyOtp(
          phoneNumber: phoneNumber,
          countryCode: countryCode,
          otp: state.otpValue,
        );

    if (response.isSuccess) {
      final user = response.data!;
      // Save user to AuthState and preferences/secure storage
      await ref.read(authStateProvider.notifier).onLoginSuccess(user);
      state = state.copyWith(isLoading: false, isVerified: true);
    } else {
      state = state.copyWith(
        isLoading: false,
        failure: InvalidOtpFailure(
          message: response.error?.message ?? 'The OTP you entered is incorrect.',
        ),
      );
    }
  }

  /// UI-only stub: simulates resending the OTP.
  Future<void> resendOtp({
    required String phoneNumber,
    required String countryCode,
  }) async {
    state = state.copyWith(
      isLoading: true,
      canResend: false,
      resendCountdown: 30,
      otpValue: '',
      failure: null,
    );
    
    // Call sendOtp to simulate resending
    await ref.read(authDataSourceProvider).sendOtp(
          phoneNumber: phoneNumber,
          countryCode: countryCode,
        );
        
    state = state.copyWith(isLoading: false);
  }
}
