import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/theme/app_theme.dart';

/// A card displaying a specific performance metric with an icon and numeric value.
class PerformanceCard extends StatelessWidget {
  const PerformanceCard({
    super.key,
    required this.iconPath,
    required this.iconBgColor,
    required this.value,
    required this.label,
  });

  final String iconPath;
  final Color iconBgColor;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md + AppSpacing.xxs),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(
          color: AppColors.borderLight,
          width: 1.0,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              iconPath,
              width: 22,
              height: 22,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 21,
                  fontVariations: [FontVariation('wght', 800)],
                  color: AppColors.textSecondaryLight,
                  height: 1.1,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 15,
                  fontVariations: const [FontVariation('wght', 500)],
                  color: AppColors.textSecondaryLight.withValues(alpha: 0.4),
                  letterSpacing: -0.8,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
