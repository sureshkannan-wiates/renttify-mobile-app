import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/theme/app_theme.dart';

class ExploreBigTabCard extends StatelessWidget {
  final int index;
  final String title;
  final String subtitle;
  final String iconPath;
  final bool isSelected;
  final VoidCallback onTap;

  const ExploreBigTabCard({
    super.key,
    required this.index,
    required this.title,
    required this.subtitle,
    required this.iconPath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final activeGradient = index == 0
        ? const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.callBg,
              AppColors.assitanceBg,
            ],
          )
        : const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.renttifyBlue,
              AppColors.renttifyBlueDark,
            ],
          );

    final activeShadowColor =
        index == 0 ? AppColors.assistanceShadow : AppColors.rentalShadow;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 125,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          gradient: isSelected ? activeGradient : null,
          color: isSelected ? null : Colors.white,
          border: isSelected
              ? null
              : Border.all(
                  color: AppColors.borderLight,
                  width: 1,
                ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? activeShadowColor
                  : Colors.black.withOpacity(0.04),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SvgPicture.asset(
              iconPath,
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                isSelected ? Colors.white : AppColors.textSecondaryLight,
                BlendMode.srcIn,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextTheme.satoshiBigTabTitle(
                    color: isSelected
                        ? Colors.white
                        : AppColors.textSecondaryLight,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  subtitle,
                  style: AppTextTheme.satoshiBigTabSubtitle(
                    color: isSelected
                        ? Colors.white.withOpacity(0.85)
                        : AppColors.textTertiaryLight,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
