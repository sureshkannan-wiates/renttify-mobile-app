import 'package:flutter/material.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/constants/app_fonts.dart';

/// Stat column widget for ViewDetailsPage (e.g. Views, Saves, Contacts, Experience).
class DetailStatColumn extends StatelessWidget {
  final String value;
  final String label;

  const DetailStatColumn({
    super.key,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontFamily: AppFonts.satoshi,
            fontSize: 21,
            fontVariations: [FontVariation('wght', 800)],
            color: AppColors.textSecondaryLight,
            letterSpacing: -1,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontFamily: AppFonts.satoshi,
            fontSize: 14,
            fontVariations: [FontVariation('wght', 600)],
            color: AppColors.viewDetailsStats,
            letterSpacing: -0.8,
          ),
        ),
      ],
    );
  }
}
