import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme/app_theme.dart';

/// Renttify-branded text input field.
///
/// Matches the design language used on the Create Profile screen and can be
/// reused on any future screen that requires a text input.
///
/// Features:
/// - Satoshi font, consistent border radius and spacing
/// - SVG prefix icon (pass [prefixIconAsset] — an asset path from [AppIcons])
/// - Optional plain [prefixIconData] (Material icon fallback)
/// - Error state with red border
/// - Read-only mode (phone field pre-filled from OTP step)
/// - Keyboard type, input formatters, max length
///
/// Usage:
/// ```dart
/// RenttifyTextField(
///   label: TextConstants.createProfileFullNameLabel,
///   hint: TextConstants.createProfileFullNameHint,
///   controller: _nameController,
///   prefixIconAsset: AppIcons.userNameIcon,
/// )
/// ```
class RenttifyTextField extends StatelessWidget {
  const RenttifyTextField({
    super.key,
    required this.label,
    this.hint,
    this.controller,
    this.prefixIconAsset,
    this.prefixIconData,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.validator,
    this.readOnly = false,
    this.inputFormatters,
    this.maxLength,
    this.onChanged,
    this.focusNode,
    this.maxLines = 1,
    this.trailingLabel,
    this.style,
    this.labelStyle,
    this.spacing,
    this.borderRadius,
  }) : assert(
          prefixIconAsset == null || prefixIconData == null,
          'Provide at most one of prefixIconAsset or prefixIconData.',
        );

  /// Field label shown above the input box.
  final String label;

  /// Placeholder text inside the input box.
  final String? hint;

  final TextEditingController? controller;

  /// Path to an SVG asset (from [AppIcons]). Takes priority over [prefixIconData].
  final String? prefixIconAsset;

  /// Fallback Material [IconData] when no SVG asset is available.
  final IconData? prefixIconData;

  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final String? Function(String?)? validator;

  /// When true the field is non-editable (used for the pre-filled phone field).
  final bool readOnly;

  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;

  /// Maximum number of lines for multiline text input.
  final int maxLines;

  /// An optional widget to show on the right side of the label (e.g. character counter).
  final Widget? trailingLabel;

  /// Optional custom text style for the input field text.
  final TextStyle? style;

  /// Optional custom text style for the label text.
  final TextStyle? labelStyle;

  /// Optional spacing between the label and the input box.
  final double? spacing;

  /// Optional border radius for the input field.
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Label & Trailing Label Row ─────────────────────────────────────────
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
            if (trailingLabel != null) trailingLabel!,
          ],
        ),

        SizedBox(height: spacing ?? AppSpacing.sm),

        // ── Input box ────────────────────────────────────────────────────────
        TextFormField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          readOnly: readOnly,
          inputFormatters: inputFormatters,
          maxLength: maxLength,
          onChanged: onChanged,
          validator: validator,
          maxLines: maxLines,
          style: style ??
              TextStyle(
                fontFamily: 'Satoshi',
                fontSize: 17,
                fontVariations: const [FontVariation('wght', 500)],
                color: readOnly
                    ? AppColors.textTertiaryLight
                    : AppColors.textPrimaryLight,
                letterSpacing: -0.5,
              ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              fontFamily: 'Satoshi',
              fontSize: 17,
              fontVariations: [FontVariation('wght', 500)],
              color: AppColors.textSecondaryLight.withValues(alpha: 0.5),
              letterSpacing: -0.5,
            ),
            counterText: '',
            filled: true,
            fillColor: readOnly
                ? AppColors.backgroundLight
                : AppColors.renttifyScaffold,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.md,
            ),
            prefixIcon: _buildPrefixIcon(),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.md),
              borderSide: const BorderSide(
                color: AppColors.borderLight,
                width: 1.2,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.md),
              borderSide: const BorderSide(
                color: AppColors.renttifyBlue,
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.md),
              borderSide: const BorderSide(
                color: AppColors.error,
                width: 1.2,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.md),
              borderSide: const BorderSide(
                color: AppColors.error,
                width: 1.5,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.md),
              borderSide: const BorderSide(
                color: AppColors.borderLight,
                width: 1.2,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget? _buildPrefixIcon() {
    if (prefixIconAsset != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: SvgPicture.asset(
          prefixIconAsset!,
          width: 20,
          height: 20,
          colorFilter: const ColorFilter.mode(
            AppColors.textTertiaryLight,
            BlendMode.srcIn,
          ),
        ),
      );
    }
    if (prefixIconData != null) {
      return Icon(
        prefixIconData,
        size: 20,
        color: AppColors.textTertiaryLight,
      );
    }
    return null;
  }
}
