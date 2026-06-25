import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/text_constants.dart';
import '../../../../../../core/theme/app_theme.dart';

class PopularCitiesGrid extends StatelessWidget {
  const PopularCitiesGrid({
    super.key,
    required this.popularCities,
    required this.selectedLocation,
    required this.onCityTap,
  });

  final List<Map<String, String>> popularCities;
  final String? selectedLocation;
  final ValueChanged<String> onCityTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          TextConstants.popularCities,
          style: const TextStyle(
            fontFamily: 'Satoshi',
            fontSize: 17,
            fontVariations: [FontVariation('wght', 800)],
            color: AppColors.textSecondaryLight,
            letterSpacing: -0.5,
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: AppSpacing.md,
            mainAxisSpacing: AppSpacing.md,
            childAspectRatio: 3,
          ),
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          itemCount: popularCities.length,
          itemBuilder: (context, index) {
            final city = popularCities[index];
            final cityName = city['name'] ?? '';
            final cityState = city['state'] ?? '';
            final isSelected = selectedLocation == cityName;

            return InkWell(
              onTap: () => onCityTap(cityName),
              borderRadius: BorderRadius.circular(AppRadius.lg),
              child: Ink(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xxs,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.renttifyBlue
                        : AppColors.borderLight,
                    width: isSelected ? 2.0 : 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 20,
                        offset: Offset(0, 5),
                        spreadRadius: 4),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xxs),
                      decoration: BoxDecoration(
                        color: AppColors.renttifyBlue.withValues(alpha: 0.05),
                        shape: BoxShape.circle,
                      ),
                      child: SvgPicture.asset(
                        AppIcons.locationPinIcon,
                        width: 16,
                        height: 16,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            cityName,
                            style: const TextStyle(
                              fontFamily: 'Satoshi',
                              fontSize: 17,
                              fontVariations: [FontVariation('wght', 600)],
                              color: AppColors.textSecondaryLight,
                              letterSpacing: -0.8,
                            ),
                          ),
                          const SizedBox(height: 1),
                          Text(
                            cityState,
                            style: const TextStyle(
                              fontFamily: 'Satoshi',
                              fontSize: 13,
                              fontVariations: [FontVariation('wght', 500)],
                              color: AppColors.textTertiaryLight,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
