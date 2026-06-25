import 'package:flutter/material.dart';
import 'package:renttify/core/constants/app_images.dart';
import '../../../../../../core/theme/app_theme.dart';

/// Top bar of the login page: Renttify logo on the left,
/// version badge on the right. Hides the version badge
/// when [showVersion] is false (error/validation state).
class LoginHeaderWidget extends StatelessWidget {
  const LoginHeaderWidget({
    super.key,
    this.showVersion = true,
    this.version = 'v2.2',
  });

  final bool showVersion;
  final String version;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.lg),
      child: Row(
        children: [
          Image.asset(AppImages.brandTextLogo, width: 125),
          const Spacer(),
          if (showVersion)
            Text(
              version,
              style: TextStyle(
                fontFamily: 'Satoshi',
                fontSize: 15,
                fontVariations: const [FontVariation('wght', 500)],
                color: AppColors.textTertiaryLight,
              ),
            ),
        ],
      ),
    );
  }
}
