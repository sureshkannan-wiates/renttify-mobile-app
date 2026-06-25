import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class HomeSectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onViewAllTap;

  const HomeSectionHeader({
    super.key,
    required this.title,
    required this.onViewAllTap,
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
            style: AppTextTheme.satoshiSectionTitle(
              color: AppColors.textSecondaryLight,
            ),
          ),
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
