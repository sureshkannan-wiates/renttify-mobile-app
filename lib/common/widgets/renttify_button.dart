import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_icons.dart';
import '../../core/theme/app_theme.dart';

/// The central reusable button widget for Renttify.
/// Supports solid gradient style (default) and outlined style.
class RenttifyButton extends StatelessWidget {
  const RenttifyButton({
    super.key,
    required this.label,
    required this.onTap,
    this.isLoading = false,
    this.isEnabled = true,
    this.showArrow = false,
    this.height = 60,
    this.fontSize = 20,
    this.isOutlined = false,
    this.borderColor,
    this.textColor,
    this.borderRadius,
    this.buttonKey,
  });

  final String label;
  final VoidCallback onTap;
  final bool isLoading;
  final bool isEnabled;
  final bool showArrow;
  final double height;
  final double fontSize;
  final bool isOutlined;
  final Color? borderColor;
  final Color? textColor;
  final double? borderRadius;
  final Key? buttonKey;

  static const _gradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      AppColors.renttifyBlue,
      AppColors.renttifyBlueDark,
    ],
  );

  bool get _isActive => isEnabled && !isLoading;

  @override
  Widget build(BuildContext context) {
    final effectiveRadius = borderRadius ?? AppRadius.lg;

    if (isOutlined) {
      return SizedBox(
        width: double.infinity,
        height: height,
        child: OutlinedButton(
          key: buttonKey,
          onPressed: _isActive ? onTap : null,
          style: OutlinedButton.styleFrom(
            foregroundColor: textColor ?? AppColors.textPrimaryLight,
            side: BorderSide(color: borderColor ?? AppColors.borderLight),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(effectiveRadius),
            ),
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          ),
          child: isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.renttifyBlue),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontFamily: 'Satoshi',
                        fontSize: fontSize,
                        fontVariations: const [FontVariation('wght', 700)],
                        color: textColor ?? AppColors.textSecondaryLight,
                        letterSpacing: fontSize > 15 ? -0.5 : -0.2,
                      ),
                    ),
                    if (showArrow) ...[
                      const SizedBox(width: AppSpacing.xs),
                      SvgPicture.asset(
                        AppIcons.nextArrow,
                        width: fontSize * 1.15,
                        colorFilter: ColorFilter.mode(
                          textColor ?? AppColors.textSecondaryLight,
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
                  ],
                ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        key: buttonKey,
        onPressed: _isActive ? onTap : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.transparent,
          disabledBackgroundColor: AppColors.renttifyBlue.withValues(alpha: 0.5),
          disabledForegroundColor: Colors.transparent,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(effectiveRadius),
            side: BorderSide(
              color: Colors.black.withValues(alpha: 0.1),
              width: 1.5,
            ),
          ),
        ),
        child: _isActive
            ? Ink(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: _gradient,
                  borderRadius: BorderRadius.circular(effectiveRadius),
                ),
                child: Container(
                  width: double.infinity,
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          fontFamily: 'Satoshi',
                          fontSize: fontSize,
                          fontVariations: const [FontVariation('wght', 700)],
                          color: textColor ?? Colors.white,
                          letterSpacing: fontSize > 15 ? -0.5 : -0.2,
                        ),
                      ),
                      if (showArrow) ...[
                        const SizedBox(width: AppSpacing.xs),
                        SvgPicture.asset(
                          AppIcons.nextArrow,
                          width: fontSize * 1.15,
                        ),
                      ],
                    ],
                  ),
                ),
              )
            : Center(
                child: isLoading
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
      ),
    );
  }
}
