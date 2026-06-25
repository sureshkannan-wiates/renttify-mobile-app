import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

/// The Renttify-branded secondary/outlined button.
///
/// Used for secondary choices or cancel-like flows (e.g., "Explore Now" on validation errors,
/// or "Not Now" on location request screens).
///
/// Parameters:
/// - [label]       — Button text (required).
/// - [onTap]       — Tap callback (required).
/// - [isLoading]   — Shows a centered spinner when true (default: false).
/// - [isEnabled]   — When false, button is disabled (default: true).
/// - [height]      — Button height (default: 54).
/// - [buttonKey]   — Optional widget key for testing.
class RenttifySecondaryButton extends StatelessWidget {
  const RenttifySecondaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.isLoading = false,
    this.isEnabled = true,
    this.height = 54,
    this.buttonKey,
  });

  final String label;
  final VoidCallback? onTap;
  final bool isLoading;
  final bool isEnabled;
  final double height;
  final Key? buttonKey;

  bool get _isActive => isEnabled && !isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: OutlinedButton(
        key: buttonKey,
        onPressed: _isActive ? onTap : null,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.textPrimaryLight,
          side: const BorderSide(color: AppColors.borderLight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          elevation: 0,
          padding: EdgeInsets.zero,
        ),
        child: isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.renttifyBlue),
                ),
              )
            : Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 19,
                  fontVariations: [FontVariation('wght', 700)],
                  color: AppColors.textSecondaryLight,
                  letterSpacing: -1,
                ),
              ),
      ),
    );
  }
}
