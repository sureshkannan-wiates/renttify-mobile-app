import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../application/otp_state.dart';
import '../../../../domain/failures/auth_failure.dart';
import '../../../../../../core/theme/app_theme.dart';

/// 6-digit OTP input composed of 6 individual boxes.
/// Delegates to a hidden [TextField] for keyboard management.
class OtpInputWidget extends ConsumerStatefulWidget {
  const OtpInputWidget({super.key});

  @override
  ConsumerState<OtpInputWidget> createState() => _OtpInputWidgetState();
}

class _OtpInputWidgetState extends ConsumerState<OtpInputWidget> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final otp = ref.watch(otpNotifierProvider.select((s) => s.otpValue));
    final failure = ref.watch(otpNotifierProvider.select((s) => s.failure));
    final hasError = failure != null;

    return Column(
      children: [
        GestureDetector(
          onTap: () => _focusNode.requestFocus(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(6, (index) {
              final isActive = otp.length == index;
              final isFilled = index < otp.length;

              return _OtpBox(
                digit: isFilled ? otp[index] : '',
                isActive: isActive,
                hasError: hasError,
              );
            }),
          ),
        ),
        // Hidden text field that drives keyboard input.
        // Wrapped in Offstage so it is fully removed from layout and paint,
        // preventing the autofill / suggestion overlay from appearing on screen.
        Offstage(
          offstage: true,
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            keyboardType: TextInputType.number,
            maxLength: 6,
            autofocus: true,
            showCursor: false,
            enableSuggestions: false,
            autocorrect: false,
            enableInteractiveSelection: false,
            autofillHints: const [],
            decoration: const InputDecoration(
              border: InputBorder.none,
              counterText: '',
            ),
            onChanged: (value) {
              ref.read(otpNotifierProvider.notifier).onOtpChanged(value);
            },
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: AppSpacing.xs),
          _OtpErrorMessage(failure: failure),
        ],
      ],
    );
  }
}

// ─── OTP Error message ────────────────────────────────────────────────────────

class _OtpErrorMessage extends StatelessWidget {
  const _OtpErrorMessage({required this.failure});

  final AuthFailure failure;

  @override
  Widget build(BuildContext context) {
    final message = switch (failure) {
      final InvalidOtpFailure f => f.message,
      final OtpExpiredFailure f => f.message,
      _ => 'Verification failed. Please try again.',
    };

    return Row(
      children: [
        const Icon(Icons.info_outline_rounded,
            color: AppColors.error, size: 14),
        const SizedBox(width: AppSpacing.xxs),
        Text(
          message,
          style: TextStyle(
            fontFamily: 'Satoshi',
            fontSize: 13,
            fontVariations: const [FontVariation('wght', 400)],
            color: AppColors.error,
          ),
        ),
      ],
    );
  }
}

// ─── Individual OTP digit box ─────────────────────────────────────────────────

class _OtpBox extends StatelessWidget {
  const _OtpBox({
    required this.digit,
    required this.isActive,
    required this.hasError,
  });

  final String digit;
  final bool isActive;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final borderColor = hasError
        ? AppColors.error
        : isActive
            ? AppColors.renttifyBlue
            : digit.isNotEmpty
                ? AppColors.renttifyBlue.withValues(alpha: 0.4)
                : AppColors.borderLight;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: 50,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: borderColor,
          width: isActive || hasError ? 2.0 : 1.0,
        ),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: AppColors.renttifyBlue.withValues(alpha: 0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      alignment: Alignment.center,
      child: digit.isNotEmpty
          ? Text(
              digit,
              style: TextStyle(
                fontFamily: 'Satoshi',
                fontSize: 22,
                fontVariations: const [FontVariation('wght', 600)],
                color: hasError ? AppColors.error : AppColors.textPrimaryLight,
              ),
            )
          : isActive
              ? _BlinkingCursor()
              : const SizedBox.shrink(),
    );
  }
}

// ─── Blinking cursor inside active OTP box ────────────────────────────────────

class _BlinkingCursor extends StatefulWidget {
  @override
  State<_BlinkingCursor> createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<_BlinkingCursor> {
  bool _visible = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 500), (_) {
      if (mounted) setState(() => _visible = !_visible);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _visible ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 100),
      child: Container(
        width: 2,
        height: 26,
        decoration: BoxDecoration(
          color: AppColors.renttifyBlue,
          borderRadius: BorderRadius.circular(AppRadius.round),
        ),
      ),
    );
  }
}
