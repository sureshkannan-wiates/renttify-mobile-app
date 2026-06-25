import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/router/app_router.dart';
import '../../../../../../core/theme/app_theme.dart';

/// Header section for the Profile page featuring back navigation, page title,
/// and a settings action button.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Back & Title
        GestureDetector(
          onTap: () => context.pop(),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                AppIcons.back,
                width: 24,
                height: 24,
                colorFilter: const ColorFilter.mode(
                  AppColors.textPrimaryLight,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              const Text(
                'Overview',
                style: TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 22,
                  fontVariations: [FontVariation('wght', 800)],
                  color: AppColors.textSecondaryLight,
                  letterSpacing: -0.8,
                ),
              ),
            ],
          ),
        ),
        // Settings Action
        GestureDetector(
          onTap: () => context.pushNamed(AppRoutes.settings),
          behavior: HitTestBehavior.opaque,
          child: Container(
            width: 42,
            height: 34,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.borderLight, width: 1),
            ),
            child: Center(
              child: SvgPicture.asset(
                AppIcons.settings,
                width: 15,
                height: 15,
                colorFilter: const ColorFilter.mode(
                  AppColors.textPrimaryLight,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
