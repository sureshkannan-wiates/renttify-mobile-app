import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../core/constants/text_constants.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../common/widgets/renttify_button.dart';
import '../../../../application/phone_auth_state.dart';

/// Primary CTA button: "Send OTP →".
/// Becomes a white outlined secondary "Explore Now" button
/// when [isSecondary] is true (validation-error state).
class SendOtpButton extends ConsumerWidget {
  const SendOtpButton({
    super.key,
    required this.onTap,
    this.isSecondary = false,
  });

  final VoidCallback onTap;
  final bool isSecondary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(
      phoneAuthNotifierProvider.select((s) => s.isLoading),
    );

    if (isSecondary) {
      return RenttifyButton(
        buttonKey: const Key('explore_now_button'),
        label: TextConstants.exploreNow,
        onTap: onTap,
        isLoading: isLoading,
        isOutlined: true,
        height: 54,
        fontSize: 19,
        textColor: AppColors.textSecondaryLight,
        borderColor: AppColors.borderLight,
      );
    }

    return RenttifyButton(
      buttonKey: const Key('send_otp_button'),
      label: TextConstants.sendOtp,
      onTap: onTap,
      isLoading: isLoading,
      showArrow: true,
    );
  }
}

