import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/router/app_router.dart';
import '../../../../../../core/theme/app_theme.dart';

/// Screen presenting the final boost pricing summary as a premium bottom sheet overlay.
class BoostSummaryPage extends StatelessWidget {
  const BoostSummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Semi-transparent click-to-dismiss area at the top
          Expanded(
            child: GestureDetector(
              onTap: () => context.pop(),
              behavior: HitTestBehavior.opaque,
              child: const SizedBox.expand(),
            ),
          ),
          // Bottom Sheet Container
          GestureDetector(
            onTap: () {}, // Prevent taps inside the sheet from dismissing it
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 12),
                  // Drag Handle
                  Center(
                    child: Container(
                      width: 48,
                      height: 5,
                      decoration: BoxDecoration(
                        color: AppColors.divider,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Title & Subtitle
                  const Text(
                    'Boost Summary',
                    style: TextStyle(
                      fontFamily: AppFonts.satoshi,
                      fontSize: 22,
                      fontVariations: [FontVariation('wght', 800)],
                      color: AppColors.textSecondaryLight,
                      letterSpacing: -0.8,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Increase visibility, reach more users, and get more enquiries faster.',
                    style: TextStyle(
                      fontFamily: AppFonts.satoshi,
                      fontSize: 15,
                      fontVariations: const [FontVariation('wght', 600)],
                      color: AppColors.aboutTitle.withValues(alpha: 0.5),
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Summary Card
                  _buildSummaryCard(),
                  const SizedBox(height: 20),
                  // Pricing Variations Heading
                  const Text(
                    'Pricing Variations',
                    style: TextStyle(
                      fontFamily: AppFonts.satoshi,
                      fontSize: 22,
                      fontVariations: [FontVariation('wght', 800)],
                      color: AppColors.aboutTitle,
                      letterSpacing: -0.8,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  // Detail list
                  _buildDetailRow('Plan selected', 'Standard'),
                  const SizedBox(height: 16),
                  _buildDetailRow('Amount', '₹ 599'),
                  const SizedBox(height: 16),
                  _buildDetailRow('Duration', '15 Days'),
                  const SizedBox(height: 16),
                  _buildDetailRow(
                      'Start & End Date', '06 May 2026 - 21 May\n2026'),
                  const SizedBox(height: 20),
                  // Total Amount Box
                  _buildTotalAmountBox(),
                  const SizedBox(height: 39),
                  // Action buttons
                  _buildActionButtons(context),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xxs),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.borderLight, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF3F3F3).withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: Image.asset(
              AppImages.featuredRentals,
              width: 130,
              height: 165,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Modern Sofa for Rent',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 15,
                    fontVariations: [FontVariation('wght', 800)],
                    color: AppColors.textSecondaryLight,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    SvgPicture.asset(
                      AppIcons.walletGray,
                      width: 10,
                      height: 10,
                    ),
                    const SizedBox(width: 4),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "₹2,599",
                            style: const TextStyle(
                              fontFamily: AppFonts.satoshi,
                              fontSize: 12,
                              fontVariations: [FontVariation('wght', 500)],
                              color: AppColors.textSecondaryLight,
                              letterSpacing: -0.8,
                            ),
                          ),
                          const TextSpan(
                            text: ' /month',
                            style: TextStyle(
                              fontFamily: AppFonts.satoshi,
                              fontSize: 12,
                              fontVariations: [FontVariation('wght', 500)],
                              color: AppColors.textQuinaryLight,
                              letterSpacing: -0.8,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // if (priceSuffixBadge.isNotEmpty) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.borderLight,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        "priceSuffixBadge",
                        style: TextStyle(
                          fontFamily: AppFonts.satoshi,
                          fontSize: 9,
                          fontVariations: const [FontVariation('wght', 700)],
                          color: AppColors.textSecondaryLight,
                          height: 1.0,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                  ],
                  // ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    SvgPicture.asset(
                      AppIcons.locationGray,
                      width: 12,
                      height: 12,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        'Navalur, Chennai',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: AppFonts.satoshi,
                          fontSize: 12,
                          fontVariations: [FontVariation('wght', 600)],
                          color: AppColors.textSecondaryLight,
                          letterSpacing: -0.8,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Listed on: May, 05 2026',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 12,
                    fontVariations: const [FontVariation('wght', 500)],
                    color: AppColors.textSecondaryLight,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 32),
                // Stats row
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    _buildStatItem(AppIcons.viewEyesGray, '655', 'Views'),
                    const SizedBox(width: AppSpacing.xl),
                    _buildStatItem(AppIcons.heartGray, '20', 'Saves'),
                    const SizedBox(width: AppSpacing.xl),
                    _buildStatItem(AppIcons.callGray, '10', 'Contacts'),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String iconPath, String value, String label) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SvgPicture.asset(
          iconPath,
          width: 13,
          height: 13,
        ),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontFamily: AppFonts.satoshi,
                fontSize: 13,
                fontVariations: [FontVariation('wght', 800)],
                color: AppColors.textSecondaryLight,
                height: 1.0,
                letterSpacing: -0.8,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontFamily: AppFonts.satoshi,
                fontSize: 11,
                fontVariations: const [FontVariation('wght', 600)],
                color: AppColors.textQuinaryLight,
                height: 1.0,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Text(
            label,
            style: TextStyle(
              fontFamily: AppFonts.satoshi,
              fontSize: 17,
              fontVariations: const [FontVariation('wght', 600)],
              color: AppColors.aboutTitle.withValues(alpha: 0.5),
              letterSpacing: -0.8,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 5,
          child: Text(
            value,
            textAlign: TextAlign.left,
            style: const TextStyle(
              fontFamily: AppFonts.satoshi,
              fontSize: 17,
              fontVariations: [FontVariation('wght', 600)],
              color: AppColors.textSecondaryLight,
              letterSpacing: -0.8,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTotalAmountBox() {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLight, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Text(
            'Total Amount',
            style: TextStyle(
              fontFamily: AppFonts.satoshi,
              fontSize: 17,
              fontVariations: [FontVariation('wght', 600)],
              color: AppColors.textSecondaryLight,
              letterSpacing: -0.8,
            ),
          ),
          Text(
            '₹ 599',
            style: TextStyle(
              fontFamily: AppFonts.satoshi,
              fontSize: 19,
              fontVariations: [FontVariation('wght', 800)],
              color: AppColors.textSecondaryLight,
              letterSpacing: -0.8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                    color: AppColors.textSecondaryLight.withValues(alpha: 0.1),
                    width: 1.5),
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Cancel',
                style: TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 17,
                  fontVariations: [FontVariation('wght', 800)],
                  color: AppColors.textSecondaryLight,
                  letterSpacing: -0.8,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: GestureDetector(
            onTap: () => context.pushReplacementNamed(AppRoutes.boostSuccess),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.whatsApp,
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Proceed',
                style: TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 17,
                  fontVariations: [FontVariation('wght', 800)],
                  color: Colors.white,
                  letterSpacing: -0.8,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
