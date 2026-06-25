import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_fonts.dart';
import '../../core/constants/app_icons.dart';
import '../../core/theme/app_theme.dart';

class AppBackNavBar extends StatelessWidget {
  const AppBackNavBar({
    super.key,
    this.title = 'Back',
    this.padding,
    this.textColor = AppColors.textPrimaryLight,
    this.onBack,
  });

  final String title;
  final EdgeInsetsGeometry? padding;
  final Color textColor;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ??
          const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
      child: GestureDetector(
        onTap: onBack ??
            () {
              if (context.canPop()) {
                context.pop();
              }
            },
        behavior: HitTestBehavior.opaque,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              AppIcons.back,
              width: 24,
              height: 24,
            ),
            const SizedBox(width: AppSpacing.xxs),
            Text(
              title,
              style: TextStyle(
                fontFamily: AppFonts.satoshi,
                fontSize: 21,
                fontVariations: const [FontVariation('wght', 800)],
                color: textColor,
                letterSpacing: -0.8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
