import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/theme/app_theme.dart';

/// Grid of statistic cards for active, rejected, pending, and total views count.
class StatsGrid extends StatelessWidget {
  const StatsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: AppSpacing.lg,
      mainAxisSpacing: AppSpacing.md,
      childAspectRatio: 2.6, // Matches wide/short design ratio
      children: [
        _buildStatCard(
          value: '10',
          label: 'Active Listing',
          iconPath: AppIcons.activeListing,
          iconColor: const Color(0xFF073DA0), // deep blue
          iconBgColor: const Color(0xFFECEFFC), // light blue tint
        ),
        _buildStatCard(
          value: '7',
          label: 'Rejected Listing',
          iconPath: AppIcons.rejectedLising,
          iconColor: const Color(0xFFDC2626), // red
          iconBgColor: const Color(0xFFFEE2E2), // light red tint
        ),
        _buildStatCard(
          value: '3',
          label: 'Pending',
          iconPath: AppIcons.pending,
          iconColor: const Color(0xFFFF9900), // orange
          iconBgColor: const Color(0xFFFFF2E0), // light orange tint
        ),
        _buildStatCard(
          value: '1,234',
          label: 'Total Views',
          iconPath: AppIcons.totalViews,
          iconColor: const Color(0xFFFF5C00), // deep orange
          iconBgColor: const Color(0xFFFFEFE6), // light deep orange tint
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String value,
    required String label,
    required String iconPath,
    required Color iconColor,
    required Color iconBgColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(
          color: AppColors.borderLight,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Stat figures
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 16,
                    fontVariations: [FontVariation('wght', 800)],
                    color: AppColors.textSecondaryLight,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 15,
                    fontVariations: const [FontVariation('wght', 500)],
                    color: AppColors.textSecondaryLight.withValues(alpha: 0.4),
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
          // Circular Icon badge
          Container(
            width: 36,
            height: 36,
            child: Center(
              child: SvgPicture.asset(
                iconPath,
                width: 25,
                height: 25,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
