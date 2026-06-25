import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/router/app_router.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../common/widgets/app_back_nav_bar.dart';

/// Screen allowing the user to select a boost package for their listing and upgrade its visibility.
class ManageBoostPage extends StatefulWidget {
  const ManageBoostPage({super.key});

  @override
  State<ManageBoostPage> createState() => _ManageBoostPageState();
}

class _ManageBoostPageState extends State<ManageBoostPage> {
  int _selectedPackageIndex = 1; // Default to 'Featured Boost' (index 1)

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.renttifyScaffold,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── 1. Header with back navigation and rental ID ──────────────────
              AppBackNavBar(
                title: '#RENT5568S4',
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.xl,
                ),
                textColor: AppColors.textSecondaryLight,
              ),

              // ── 2. Scrollable Body ───────────────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSummaryCard(),
                      const SizedBox(height: AppSpacing.lg + 6),
                      const Text(
                        'Choose a Listing to Boost',
                        style: TextStyle(
                          fontFamily: AppFonts.satoshi,
                          fontSize: 22,
                          fontVariations: [FontVariation('wght', 800)],
                          color: AppColors.aboutTitle,
                          letterSpacing: -0.8,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md + 2),
                      _buildPackageCard(
                        index: 0,
                        name: 'Basic Boost',
                        price: '₹349',
                        duration: '7 days',
                      ),
                      const SizedBox(height: AppSpacing.md + 4),
                      _buildPackageCard(
                        index: 1,
                        name: 'Featured Boost',
                        price: '₹599',
                        duration: '15 days',
                        isPopular: true,
                      ),
                      const SizedBox(height: AppSpacing.md + 4),
                      _buildPackageCard(
                        index: 2,
                        name: 'Premium Boost',
                        price: '₹899',
                        duration: '30 days',
                      ),
                      const SizedBox(height: AppSpacing.lg),
                    ],
                  ),
                ),
              ),

              // ── 3. Bottom Sticky Upgrade Actions ──────────────────────────────
              _buildBottomActions(context),
            ],
          ),
        ),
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

  Widget _buildPackageCard({
    required int index,
    required String name,
    required String price,
    required String duration,
    bool isPopular = false,
  }) {
    final isSelected = _selectedPackageIndex == index;
    final borderColor =
        isSelected ? AppColors.addButton : AppColors.borderLight;
    final buttonColor = isSelected ? AppColors.addButton : Colors.white;
    final buttonTextColor = isSelected ? Colors.white : AppColors.addButton;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _selectedPackageIndex = index;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md, vertical: AppSpacing.md),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFFFF8F2) : Colors.white,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(
                color: borderColor,
                width: isSelected ? 1.5 : 1.2,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            fontFamily: AppFonts.satoshi,
                            fontSize: 17,
                            fontVariations: [FontVariation('wght', 800)],
                            color: AppColors.textSecondaryLight,
                            letterSpacing: -0.8,
                          ),
                        ),
                        const SizedBox(width: 4),
                        SvgPicture.asset(
                          AppIcons.infoBoost,
                          width: 13,
                          height: 13,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: price,
                            style: const TextStyle(
                              fontFamily: AppFonts.satoshi,
                              fontSize: 15,
                              fontVariations: [FontVariation('wght', 800)],
                              color: AppColors.textSecondaryLight,
                              letterSpacing: -0.8,
                            ),
                          ),
                          TextSpan(
                            text: ' / $duration',
                            style: TextStyle(
                              fontFamily: AppFonts.satoshi,
                              fontSize: 12,
                              fontVariations: const [
                                FontVariation('wght', 600)
                              ],
                              color: AppColors.inActiveCategory,
                              letterSpacing: -0.8,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedPackageIndex = index;
                    });
                  },
                  child: Container(
                    height: 32,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: buttonColor,
                      border: Border.all(
                        color: AppColors.addButton,
                        width: 1.2,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'CHOOSE',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 12,
                        fontVariations: const [FontVariation('wght', 800)],
                        color: buttonTextColor,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (isPopular)
          Positioned(
            top: -9,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.callBg,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Text(
                'MOST POPULAR',
                style: TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 9,
                  fontVariations: [FontVariation('wght', 700)],
                  color: Colors.white,
                  letterSpacing: -0.3,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.md,
        bottom: MediaQuery.of(context).padding.bottom + AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(
          top: BorderSide(
            color: AppColors.borderLight,
            width: 1.0,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF3F3F3).withValues(alpha: 0.5),
            spreadRadius: 2,
            blurRadius: 15,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Upgrade Now Button
          GestureDetector(
            onTap: () => context.pushNamed(AppRoutes.boostSummary),
            child: Container(
              height: 52,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.callBg,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Upgrade Now',
                style: TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 18,
                  fontVariations: [FontVariation('wght', 800)],
                  color: Colors.white,
                  letterSpacing: -0.8,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Cancel Button
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              height: 36,
              width: double.infinity,
              alignment: Alignment.center,
              child: Text(
                'Cancel',
                style: TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 16,
                  fontVariations: const [FontVariation('wght', 800)],
                  color: AppColors.textSecondaryLight,
                  letterSpacing: -0.8,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
