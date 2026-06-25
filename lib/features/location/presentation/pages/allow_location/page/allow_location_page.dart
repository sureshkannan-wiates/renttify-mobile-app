import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/widgets/renttify_button.dart';
import '../../../../../../common/widgets/renttify_secondary_button.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/constants/text_constants.dart';
import '../../../../../../core/router/app_router.dart';
import '../../../../../../core/theme/app_theme.dart';

/// Allow Location Access Page.
/// Shows up after successful profile creation to ask the user for location permission.
class AllowLocationPage extends StatelessWidget {
  const AllowLocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.renttifyScaffold,
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.xs,
            AppSpacing.md,
            AppSpacing.md,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RenttifyButton(
                buttonKey: const Key('allow_location_access_button'),
                label: TextConstants.locationAllowButton,
                onTap: () {
                  // Simulate permission acceptance and push to choose location screen.
                  context.pushNamed(AppRoutes.chooseLocation);
                },
                showArrow: false,
              ),

              const SizedBox(height: AppSpacing.md),
              RenttifySecondaryButton(
                buttonKey: const Key('not_now_location_button'),
                label: TextConstants.locationNotNowButton,
                onTap: () {
                  // User chose not to auto-detect, push to manual choose location screen.
                  context.pushNamed(AppRoutes.chooseLocation);
                },
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: AppSpacing.xl),
              // Title: "Allow Location Access"
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Text(
                  TextConstants.locationTitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 27,
                    fontVariations: [FontVariation('wght', 800)],
                    color: AppColors.textSecondaryLight,
                    height: 1.25,
                    letterSpacing: -1,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              // Subtitle: "Enable location access to find nearby products..."
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Text(
                  TextConstants.locationSubtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 16,
                    fontVariations: [FontVariation('wght', 500)],
                    color: AppColors.textTertiaryLight,
                    height: 1.5,
                    letterSpacing: -0.8,
                  ),
                ),
              ),
              // 3D map illustration
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  child: Image.asset(
                    AppImages.allowlocation,
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
