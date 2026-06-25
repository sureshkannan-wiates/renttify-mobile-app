import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/text_constants.dart';
import '../../../../../../core/theme/app_theme.dart';

/// "Continue as Guest →" branded text link.
/// Navigates to the guest/home flow when tapped.
class GuestLoginButton extends StatelessWidget {
  const GuestLoginButton({
    super.key,
    required this.onTap,
  });

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      key: const Key('continue_as_guest_button'),
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: AppColors.renttifyBlue,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            TextConstants.continueAsGuest,
            style: TextStyle(
              fontFamily: 'Satoshi',
              fontSize: 20,
              fontVariations: const [FontVariation('wght', 700)],
              letterSpacing: -0.5,
              foreground: Paint()
                ..shader = const LinearGradient(
                  colors: [
                    AppColors.renttifyBlue, // Start color
                    AppColors.renttifyBlueDark, // End color
                  ],
                ).createShader(
                  const Rect.fromLTWH(0, 0, 220, 40),
                ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          SvgPicture.asset(
            AppIcons.nextArrow,
            width: 20,
            colorFilter: ColorFilter.mode(
              AppColors.renttifyBlue,
              BlendMode.srcIn,
            ),
          ),
        ],
      ),
    );
  }
}
