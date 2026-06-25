import 'package:flutter/material.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/theme/app_theme.dart';

/// A simple row layout for presenting key-value data on the Manage Rental screen.
class ManageDetailRow extends StatelessWidget {
  const ManageDetailRow({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontFamily: AppFonts.satoshi,
                fontSize: 17,
                fontVariations: const [FontVariation('wght', 600)],
                color: AppColors.aboutTitle.withValues(alpha: 0.5),
                letterSpacing: -0.8,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontFamily: AppFonts.satoshi,
                fontSize: 17,
                fontVariations: [FontVariation('wght', 600)],
                color: AppColors.textSecondaryLight,
                height: 1.5,
                letterSpacing: -0.8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
