import 'package:flutter/material.dart';
import 'package:renttify/common/widgets/renttify_button.dart';
import 'package:renttify/core/theme/app_theme.dart';
import 'package:renttify/core/util/responsiveness.dart';

/// A reusable widget for full-screen status pages.
/// Used for screens like Profile Success, No Connection, and Maintenance.
class StatusPageWidget extends StatelessWidget {
  const StatusPageWidget({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    this.subtitleColor,
    this.buttonLabel,
    this.buttonKey,
    this.onButtonTap,
    this.isButtonLoading = false,
    this.showButtonArrow = false,
    this.canPop = false,
  });

  final String imagePath;
  final String title;
  final String subtitle;
  final Color? subtitleColor;
  
  final String? buttonLabel;
  final Key? buttonKey;
  final VoidCallback? onButtonTap;
  final bool isButtonLoading;
  final bool showButtonArrow;
  
  final bool canPop;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: canPop,
      child: Scaffold(
        backgroundColor: AppColors.renttifyScaffold,
        bottomNavigationBar: buttonLabel != null && onButtonTap != null
            ? SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.xs,
                    AppSpacing.md,
                    AppSpacing.md,
                  ),
                  child: RenttifyButton(
                    buttonKey: buttonKey,
                    label: buttonLabel!,
                    isLoading: isButtonLoading,
                    onTap: onButtonTap!,
                    showArrow: showButtonArrow,
                  ),
                ),
              )
            : const SizedBox.shrink(),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppSpacing.md,
              horizontal: AppSpacing.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Spacer(),
                // Illustration
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: Image.asset(
                    imagePath,
                    height: context.screenHeight * 0.4,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),

                // Title
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: AppTextTheme.satoshiDisplayMedium(
                    color: AppColors.textSecondaryLight,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),

                // Subtitle
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: AppTextTheme.satoshiLabel(
                    color: subtitleColor ?? Colors.black.withValues(alpha: 0.6),
                  ),
                ),
                const Spacer(flex: 2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
