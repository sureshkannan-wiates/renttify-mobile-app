import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/router/app_router.dart';

/// Quick actions section displaying listing categories and boosting shortcuts.
class QuickActionsSection extends StatelessWidget {
  const QuickActionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontFamily: AppFonts.satoshi,
            fontSize: 19,
            fontVariations: [FontVariation('wght', 800)],
            color: AppColors.textSecondaryLight,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),

        // 1: All Rental Listing
        _buildActionCard(
          title: 'All Rental\nListing',
          iconPath: AppIcons.allRentalListing,
          bgColor: AppColors.addServiceRentalBgColor, // light orange
          borderColor: AppColors.performanceCardBg.withValues(alpha: 0.2),
          textColor: AppColors.performanceCardBg, // dark orange
          iconColor: AppColors.performanceCardBg,
          onTap: () => context.pushNamed(AppRoutes.myRentals),
        ),
        const SizedBox(height: AppSpacing.md),

        // 2: All Assistance Listing with Banner
        _buildAssistanceCard(context),
        const SizedBox(height: AppSpacing.md),

        // 3: Boost a Listing
        _buildActionCard(
          title: 'Boost a\nListing',
          iconPath: AppIcons.boostListing,
          bgColor: AppColors.boostBg.withValues(alpha: 0.05), // light orange
          borderColor: AppColors.boostBg.withValues(alpha: 0.2),
          textColor: AppColors.boostBg, // dark orange
          iconColor: AppColors.boostBg,
          onTap: () => context.pushNamed(AppRoutes.boostListings),
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required String title,
    required String iconPath,
    required Color bgColor,
    required Color borderColor,
    required Color textColor,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 85,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: borderColor,
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 16,
                  fontVariations: const [FontVariation('wght', 800)],
                  color: textColor,
                  height: 1.2,
                  letterSpacing: -0.5,
                ),
              ),
            ),
            SvgPicture.asset(
              iconPath,
              width: 28,
              height: 28,
              colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAssistanceCard(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.renttifyBlue.withValues(alpha: 0.05), // light blue
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: AppColors.renttifyBlue.withValues(alpha: 0.2),
            width: 1.2,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md + AppSpacing.xxs,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'All Assistance\nListing',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 16,
                        fontVariations: const [FontVariation('wght', 800)],
                        color: AppColors.renttifyBlue,
                        height: 1.2,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                  SvgPicture.asset(
                    AppIcons.allAssistanceListing,
                    width: 28,
                    height: 28,
                    colorFilter: const ColorFilter.mode(
                        AppColors.renttifyBlue, BlendMode.srcIn),
                  ),
                ],
              ),
            ),
            // Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.renttifyBlue.withValues(alpha: 0.05),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(AppRadius.lg - 1),
                  bottomRight: Radius.circular(AppRadius.lg - 1),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'COMPLETE PROFILE',
                    style: TextStyle(
                      fontFamily: AppFonts.satoshi,
                      fontSize: 13,
                      fontVariations: const [FontVariation('wght', 700)],
                      color: AppColors.renttifyBlue,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.keyboard_double_arrow_right_rounded,
                    color: AppColors.renttifyBlue,
                    size: 16,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
