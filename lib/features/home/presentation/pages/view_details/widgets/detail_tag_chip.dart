import 'package:flutter/material.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/constants/app_fonts.dart';

/// Tag chip widget for ViewDetailsPage categories.
class DetailTagChip extends StatelessWidget {
  final String text;

  const DetailTagChip({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.viewDetailsTagBg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: AppFonts.satoshi,
          fontSize: 13,
          fontVariations: [FontVariation('wght', 500)],
          color: AppColors.textSecondaryLight,
          letterSpacing: -0.8,
        ),
      ),
    );
  }
}
