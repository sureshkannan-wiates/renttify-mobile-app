import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/text_constants.dart';
import '../../../../../../core/theme/app_theme.dart';

class UseCurrentLocationCard extends StatelessWidget {
  const UseCurrentLocationCard({
    super.key,
    required this.onTap,
    required this.isDetecting,
  });

  final VoidCallback onTap;
  final bool isDetecting;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: const Key('choose_location_current_button'),
      onTap: isDetecting ? null : onTap,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: Ink(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: AppColors.renttifyBlue.withOpacity(0.03),
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.all(Radius.circular(6)),
                  border:
                      Border.all(color: AppColors.renttifyBlue, width: 1.5)),
              child: isDetecting
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.renttifyBlue),
                      ),
                    )
                  : SvgPicture.asset(
                      AppIcons.currentLocationIcon,
                      width: 24,
                      height: 24,
                      colorFilter: const ColorFilter.mode(
                        AppColors.renttifyBlue,
                        BlendMode.srcIn,
                      ),
                    ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    TextConstants.useCurrentLocation,
                    style: const TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 16,
                      fontVariations: [FontVariation('wght', 600)],
                      color: AppColors.textSecondaryLight,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    TextConstants.useCurrentLocationSubtitle,
                    style: TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 13,
                      fontVariations: [FontVariation('wght', 500)],
                      color:
                          AppColors.textSecondaryLight.withValues(alpha: 0.7),
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
