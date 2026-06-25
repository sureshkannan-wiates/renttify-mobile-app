import 'package:flutter/material.dart';

import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/theme/app_theme.dart';

/// Hero section of the login page showing the marketing headline,
/// subtitle, and the hero illustration image.
class LoginHeroSection extends StatelessWidget {
  const LoginHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: AppSpacing.md),
        _HeadlineText(),
        const SizedBox(height: AppSpacing.sm),
        const _SubtitleText(),
        const _HeroImage(),
      ],
    );
  }
}

class _HeadlineText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Explore. Rent.\nGet Things ',
            style: TextStyle(
              fontFamily: 'Satoshi',
              fontSize: 33,
              fontVariations: const [FontVariation('wght', 800)],
              color: AppColors.textPrimaryLight,
              height: 1.25,
              letterSpacing: -1,
            ),
          ),
          TextSpan(
            text: 'Done.',
            style: TextStyle(
              fontFamily: 'Satoshi',
              fontSize: 33,
              fontVariations: const [FontVariation('wght', 800)],
              color: AppColors.renttifyBlue,
              height: 1.25,
              letterSpacing: -1,
            ),
          ),
        ],
      ),
    );
  }
}

class _SubtitleText extends StatelessWidget {
  const _SubtitleText();

  @override
  Widget build(BuildContext context) {
    return Text(
      'Explore products, services, and verified providers\nacross your city.',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontFamily: 'Satoshi',
        fontSize: 16,
        fontVariations: const [FontVariation('wght', 600)],
        color: AppColors.textTertiaryLight,
        height: 1.5,
        letterSpacing: -0.5,
      ),
    );
  }
}

class _HeroImage extends StatelessWidget {
  const _HeroImage();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppImages.loginHero,
      fit: BoxFit.contain,
      height: 240,
      errorBuilder: (_, __, ___) => const SizedBox(height: 240),
    );
  }
}
