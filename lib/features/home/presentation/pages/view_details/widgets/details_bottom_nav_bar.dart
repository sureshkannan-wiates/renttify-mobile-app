import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/app_fonts.dart';

/// Sticky bottom bar with Starting Price, Call Now button, and WhatsApp icon.
class DetailsBottomNavBar extends StatelessWidget {
  final String priceText;
  final VoidCallback onCallTap;
  final VoidCallback onWhatsAppTap;

  const DetailsBottomNavBar({
    super.key,
    required this.priceText,
    required this.onCallTap,
    required this.onWhatsAppTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Starting from',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 16,
                    fontVariations: const [FontVariation('wght', 600)],
                    color: AppColors.aboutTitle.withValues(alpha: 0.5),
                    letterSpacing: -0.8,
                  ),
                ),
                Text(
                  priceText,
                  style: const TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 23,
                    fontVariations: [FontVariation('wght', 700)],
                    color: AppColors.textSecondaryLight,
                    letterSpacing: -0.8,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                GestureDetector(
                  onTap: onCallTap,
                  child: Container(
                    height: 44,
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF7A00),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          AppIcons.call,
                          width: 14,
                          height: 14,
                          colorFilter: const ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Call Now',
                          style: TextStyle(
                            fontFamily: AppFonts.satoshi,
                            fontSize: 15,
                            fontVariations: [
                              FontVariation('wght', 700)
                            ],
                            color: Colors.white,
                            letterSpacing: -0.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: onWhatsAppTap,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.whatsApp.withValues(alpha: 0.1),
                      border: Border.all(
                        color: AppColors.whatsApp.withValues(alpha: 0.1),
                        width: 1.2,
                      ),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        AppIcons.viewDetailsWhatsApp,
                        width: 18,
                        height: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
