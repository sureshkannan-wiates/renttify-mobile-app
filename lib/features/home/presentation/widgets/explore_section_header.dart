import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class ExploreSectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onViewAllTap;
  final bool showViewAll;

  const ExploreSectionHeader({
    super.key,
    required this.title,
    required this.onViewAllTap,
    this.showViewAll = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppTextTheme.satoshiSectionTitleLarge(
              color: AppColors.textSecondaryLight,
            ),
          ),
          if (showViewAll)
            GestureDetector(
              onTap: onViewAllTap,
              child: Text(
                'View All',
                style: AppTextTheme.satoshiViewAll(
                  color: AppColors.textTertiaryLight,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
