import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/theme/app_theme.dart';

/// "or" divider row + Google and Apple circular icon buttons.
/// Shown only in the default (non-error) state of the login screen.
class SocialLoginRow extends StatelessWidget {
  const SocialLoginRow({
    super.key,
    required this.onGoogleTap,
    required this.onAppleTap,
  });

  final VoidCallback onGoogleTap;
  final VoidCallback onAppleTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _OrDivider(),
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SocialIconButton(
              key: const Key('google_signin_button'),
              iconPath: AppIcons.googleLogo,
              onTap: onGoogleTap,
            ),
            const SizedBox(width: AppSpacing.lg),
            _SocialIconButton(
              key: const Key('apple_signin_button'),
              iconPath: AppIcons.appleLogo,
              onTap: onAppleTap,
            ),
          ],
        ),
      ],
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.divider)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(
            'or',
            style: TextStyle(
              fontFamily: 'Satoshi',
              fontSize: 21,
              fontVariations: const [FontVariation('wght', 600)],
              color: AppColors.textQuaternaryLight,
              letterSpacing: -0.5,
            ),
          ),
        ),
        const Expanded(child: Divider(color: AppColors.divider)),
      ],
    );
  }
}

class _SocialIconButton extends StatelessWidget {
  const _SocialIconButton({
    super.key,
    required this.iconPath,
    required this.onTap,
  });

  final String iconPath;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.round),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Center(
          child: SvgPicture.asset(
            iconPath,
            height: 26,
            width: 26,
          ),
        ),
      ),
    );
  }
}
