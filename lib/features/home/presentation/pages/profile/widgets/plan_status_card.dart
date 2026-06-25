import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/theme/app_theme.dart';

/// Card showing the user's active membership plan details, including validation dates,
/// progress indicator, and a button to view plan details.
class PlanStatusCard extends StatelessWidget {
  const PlanStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF4EB), // very light peach/orange tint
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: const Color(0xFFFFE3CE), // matching subtle border
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Orange Crown Box
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFECE0), // orange box background
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    AppIcons.popularPlan,
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(
                      AppColors.addButton,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              // Plan Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Popular Plan',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 16,
                        fontVariations: [FontVariation('wght', 800)],
                        color: AppColors.textPrimaryLight,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Valid till 18 Jun 2025',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 12,
                        fontVariations: const [FontVariation('wght', 500)],
                        color: AppColors.textSecondaryLight.withValues(alpha: 0.5),
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
              ),
              // View Plan Button
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.addButton,
                  side: const BorderSide(color: AppColors.addButton, width: 1.2),
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 4),
                  minimumSize: const Size(0, 32),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                ),
                child: const Text(
                  'View Plan',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 12,
                    fontVariations: [FontVariation('wght', 700)],
                    letterSpacing: -0.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.round),
            child: const SizedBox(
              width: 200, // progress bar takes partial width of the card as in design
              child: LinearProgressIndicator(
                value: 0.35, // mock progress
                minHeight: 6,
                backgroundColor: Color(0xFFFFE4D0),
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.addButton),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
