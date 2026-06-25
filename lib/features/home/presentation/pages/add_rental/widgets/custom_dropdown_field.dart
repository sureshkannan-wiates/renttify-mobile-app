import 'package:flutter/material.dart';
import '../../../../../../core/theme/app_theme.dart';

/// Custom Styled Dropdown field that mimics RenttifyTextField.
class CustomDropdownField extends StatelessWidget {
  final String label;
  final String? value;
  final String hint;
  final VoidCallback onTap;
  final TextStyle? labelStyle;
  final double? spacing;
  final double? borderRadius;

  const CustomDropdownField({
    super.key,
    required this.label,
    required this.value,
    required this.hint,
    required this.onTap,
    this.labelStyle,
    this.spacing,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: labelStyle ??
              const TextStyle(
                fontFamily: 'Satoshi',
                fontSize: 17,
                fontVariations: [FontVariation('wght', 500)],
                color: AppColors.textSecondaryLight,
                letterSpacing: -0.5,
              ),
        ),
        SizedBox(height: spacing ?? AppSpacing.sm),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.md,
            ),
            decoration: BoxDecoration(
              color: AppColors.renttifyScaffold,
              borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.md),
              border: Border.all(
                color: AppColors.borderLight,
                width: 1.2,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value ?? hint,
                  style: TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 17,
                    fontVariations: const [FontVariation('wght', 500)],
                    color: value != null
                        ? AppColors.textPrimaryLight
                        : AppColors.textSecondaryLight.withValues(alpha: 0.5),
                    letterSpacing: -0.5,
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: AppColors.textSecondaryLight.withValues(alpha: 0.5),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
