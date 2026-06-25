import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../features/home/presentation/pages/add_rental/widgets/dashed_border_painter.dart';

class DashedAddButton extends StatelessWidget {
  const DashedAddButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        painter: DashedBorderPainter(
          color: AppColors.renttifyBlue,
          borderRadius: AppRadius.md,
          strokeWidth: 1,
        ),
        child: Container(
          color: AppColors.renttifyBlue.withValues(alpha: 0.05),
          width: double.infinity,
          height: 56,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.add_circle_outline_rounded,
                color: AppColors.renttifyBlue,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 19,
                  fontVariations: [FontVariation('wght', 800)],
                  color: AppColors.renttifyBlue,
                  letterSpacing: -0.8,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
