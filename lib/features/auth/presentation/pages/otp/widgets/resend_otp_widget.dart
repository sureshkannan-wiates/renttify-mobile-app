import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../application/otp_state.dart';
import '../../../../../../core/theme/app_theme.dart';

/// Resend OTP countdown + button row.
/// Shows a 30-second countdown. Once expired, shows a tappable "Resend OTP" link.
class ResendOtpWidget extends ConsumerStatefulWidget {
  const ResendOtpWidget({
    super.key,
    required this.phone,
    required this.dialCode,
  });

  final String phone;
  final String dialCode;

  @override
  ConsumerState<ResendOtpWidget> createState() => _ResendOtpWidgetState();
}

class _ResendOtpWidgetState extends ConsumerState<ResendOtpWidget> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      ref.read(otpNotifierProvider.notifier).onCountdownTick();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canResend = ref.watch(otpNotifierProvider.select((s) => s.canResend));
    final countdown = ref.watch(otpNotifierProvider.select((s) => s.resendCountdown));

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Resend OTP in 00:${countdown.toString().padLeft(2, '0')}',
          style: TextStyle(
            fontFamily: 'Satoshi',
            fontSize: 15,
            fontVariations: const [FontVariation('wght', 500)],
            color: AppColors.textSecondaryLight,
            letterSpacing: -0.2,
          ),
        ),
        GestureDetector(
          onTap: canResend ? _onResend : null,
          child: Text(
            "Didn't receive code?",
            style: TextStyle(
              fontFamily: 'Satoshi',
              fontSize: 15,
              fontVariations: const [FontVariation('wght', 600)],
              color: canResend
                  ? AppColors.textPrimaryLight
                  : AppColors.textPrimaryLight.withValues(alpha: 0.5),
              decoration: TextDecoration.underline,
              decorationColor: canResend
                  ? AppColors.textPrimaryLight
                  : AppColors.textPrimaryLight.withValues(alpha: 0.5),
              letterSpacing: -0.2,
            ),
          ),
        ),
      ],
    );
  }

  void _onResend() {
    ref.read(otpNotifierProvider.notifier).resendOtp(
          phoneNumber: widget.phone,
          countryCode: widget.dialCode,
        );
    _startCountdown();
  }
}
