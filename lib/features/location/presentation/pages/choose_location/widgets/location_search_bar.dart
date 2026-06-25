import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/constants/text_constants.dart';

class LocationSearchBar extends StatelessWidget {
  const LocationSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.borderLight, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        key: const Key('choose_location_search_field'),
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(
          fontFamily: 'Satoshi',
          fontSize: 16,
          fontVariations: [FontVariation('wght', 500)],
          color: AppColors.textSecondaryLight,
          letterSpacing: -0.1,
        ),
        decoration: InputDecoration(
          hintText: TextConstants.searchLocationHint,
          hintStyle: const TextStyle(
            fontFamily: 'Satoshi',
            fontSize: 17,
            fontVariations: [FontVariation('wght', 500)],
            color: AppColors.textSecondaryLight,
            letterSpacing: -0.8,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(14.0),
            child: SvgPicture.asset(
              AppIcons.searchIcon,
            ),
          ),
          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear,
                      color: AppColors.textTertiaryLight),
                  onPressed: onClear,
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}
