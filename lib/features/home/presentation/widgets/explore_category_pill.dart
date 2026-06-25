import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/theme/app_theme.dart';

class ExploreCategoryPill extends StatelessWidget {
  final String title;
  final String subtitle;
  final String iconPath;
  final bool isActive;
  final int selectedTabIndex;

  const ExploreCategoryPill({
    super.key,
    required this.title,
    required this.subtitle,
    required this.iconPath,
    required this.selectedTabIndex,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    final activeBgColor = selectedTabIndex == 0
        ? AppColors.activeAssistancecategory.withValues(alpha: 0.1)
        : AppColors.activeRentalcategory.withValues(alpha: 0.1);
    final activeBorderColor = selectedTabIndex == 0
        ? AppColors.activeAssistancecategory.withValues(alpha: 0.1)
        : AppColors.activeRentalcategory.withValues(alpha: 0.1);
    final activeIconColor = selectedTabIndex == 0
        ? AppColors.callBg
        : AppColors.activeRentalcategory;
    final textColor = selectedTabIndex == 0
        ? AppColors.activeAssistancecategory
        : AppColors.activeRentalcategory;

    return Container(
      margin: const EdgeInsets.only(right: AppSpacing.sm),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: isActive ? activeBgColor : Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(
          color: isActive ? activeBorderColor : AppColors.borderLight,
          width: 1.2,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppRadius.sm),
              border: Border.all(
                color: isActive ? activeBorderColor : AppColors.borderLight,
                width: 1.2,
              ),
            ),
            child: SvgPicture.asset(
              iconPath,
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                isActive ? activeIconColor : AppColors.textTertiaryLight,
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextTheme.satoshiCategoryPillTitle(
                  color: isActive ? textColor : AppColors.textSecondaryLight,
                ),
              ),
              Text(
                subtitle,
                style: AppTextTheme.satoshiCategoryPillSubtitle(
                  color: isActive
                      ? AppColors.textSecondaryLight
                      : AppColors.inActiveCategory,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
