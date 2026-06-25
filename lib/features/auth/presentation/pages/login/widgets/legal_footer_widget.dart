import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/constants/text_constants.dart';
import '../../../../../../core/theme/app_theme.dart';

/// "By continuing, you agree to our Terms of Service & Privacy Policy" footer.
/// The links are rendered as tappable [TextSpan] in Renttify blue.
class LegalFooterWidget extends StatelessWidget {
  const LegalFooterWidget({
    super.key,
    required this.onTermsTap,
    required this.onPrivacyTap,
  });

  final VoidCallback onTermsTap;
  final VoidCallback onPrivacyTap;

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: TextStyle(
          fontFamily: 'Satoshi',
          fontSize: 15,
          letterSpacing: -0.8,
          fontVariations: const [FontVariation('wght', 500)],
          color: AppColors.textSecondaryLight,
          height: 1.6,
        ),
        children: [
          const TextSpan(text: TextConstants.byContiuingAgreement),
          TextSpan(
            text: TextConstants.termsOfService,
            style: const TextStyle(
              fontFamily: 'Satoshi',
              fontSize: 15,
              fontVariations: [FontVariation('wght', 800)],
              color: AppColors.renttifyBlue,
              letterSpacing: -0.8,
              decoration: TextDecoration.none,
            ),
            recognizer: TapGestureRecognizer()..onTap = onTermsTap,
          ),
          const TextSpan(text: TextConstants.and),
          TextSpan(
            text: TextConstants.privacyPolicy,
            style: const TextStyle(
              fontFamily: 'Satoshi',
              fontSize: 15,
              fontVariations: [FontVariation('wght', 800)],
              color: AppColors.renttifyBlue,
              letterSpacing: -0.8,
              decoration: TextDecoration.none,
            ),
            recognizer: TapGestureRecognizer()..onTap = onPrivacyTap,
          ),
        ],
      ),
    );
  }
}
