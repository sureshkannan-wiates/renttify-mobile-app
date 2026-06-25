import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/text_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../common/widgets/renttify_button.dart';

/// Unified CTA card: secure banner + gradient button.
///
/// White top section (lock icon + text) sits flush on the gradient CTA.
/// Both share the same outer border-radius (24 px); only the bottom corners
/// of the gradient section are rounded so the card reads as one unit.
class CreateProfileCtaCard extends StatelessWidget {
  const CreateProfileCtaCard({
    super.key,
    required this.isLoading,
    required this.isEnabled,
    required this.onTap,
  });

  final bool isLoading;
  final bool isEnabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _SecureBannerSection(),
          RenttifyButton(
            label: TextConstants.createProfileButton,
            onTap: onTap,
            isLoading: isLoading,
            isEnabled: isEnabled,
            showArrow: true,
            height: 56,
            borderRadius: 0,
          ),
        ],
      ),
    );
  }
}

// ─── Top: white secure-privacy row ───────────────────────────────────────────

class _SecureBannerSection extends StatelessWidget {
  const _SecureBannerSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        9,
        AppSpacing.md,
        6,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            AppColors.secureBannerStart.withValues(alpha: 0.13),
            AppColors.secureBannerEnd.withValues(alpha: 0.0),
          ],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SvgPicture.asset(
            AppIcons.secureIcon,
            width: 16,
            height: 16,
          ),
          const SizedBox(width: AppSpacing.xs),
          Text(
            TextConstants.createProfileSecureBanner,
            style: const TextStyle(
              fontFamily: 'Satoshi',
              fontSize: 13,
              fontVariations: [FontVariation('wght', 500)],
              color: AppColors.renttifyBlue,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }
}

