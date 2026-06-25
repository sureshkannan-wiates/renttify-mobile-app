import 'package:flutter/material.dart';

import '../../../../../../core/constants/text_constants.dart';
import '../../../../../../core/theme/app_theme.dart';

class LocationSearchResultsList extends StatelessWidget {
  const LocationSearchResultsList({
    super.key,
    required this.filteredResults,
    required this.selectedLocation,
    required this.onResultTap,
  });

  final List<Map<String, String>> filteredResults;
  final String? selectedLocation;
  final ValueChanged<String> onResultTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          TextConstants.searchResults,
          style: const TextStyle(
            fontFamily: 'Satoshi',
            fontSize: 17,
            fontVariations: [FontVariation('wght', 800)],
            color: AppColors.textSecondaryLight,
            letterSpacing: -0.8,
            height: 1,
          ),
        ),
        if (filteredResults.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
            child: Center(
              child: Text(
                'No locations found. Try a different search.',
                style: TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 17,
                  fontVariations: [FontVariation('wght', 500)],
                  color: AppColors.textSecondaryLight,
                  letterSpacing: -0.8,
                ),
              ),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredResults.length,
            separatorBuilder: (context, index) => const Divider(
              color: AppColors.borderLight,
              height: 1,
            ),
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) {
              final loc = filteredResults[index];
              final title = loc['title'] ?? '';
              final subtitle = loc['subtitle'] ?? '';
              final locationString = '$title, $subtitle';
              final isSelected = selectedLocation == locationString;

              return ListTile(
                contentPadding: EdgeInsets.zero,
                onTap: () => onResultTap(locationString),
                title: Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 17,
                    fontVariations: const [FontVariation('wght', 600)],
                    color: isSelected
                        ? AppColors.renttifyBlue
                        : AppColors.textSecondaryLight,
                    letterSpacing: -0.8,
                    height: 2,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 2.0),
                  child: Text(
                    subtitle,
                    style: const TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 13,
                      fontVariations: [FontVariation('wght', 500)],
                      color: AppColors.textSecondaryLight,
                      letterSpacing: -0.8,
                    ),
                  ),
                ),
                trailing: isSelected
                    ? const Icon(
                        Icons.check_circle,
                        color: AppColors.renttifyBlue,
                      )
                    : null,
              );
            },
          ),
      ],
    );
  }
}
