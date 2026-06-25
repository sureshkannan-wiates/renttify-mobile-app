import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/router/app_router.dart';
import '../widgets/manage_horizontal_card.dart';

/// Screen allowing users to view currently boosted listings and boost other active listings.
class BoostListingsPage extends StatelessWidget {
  const BoostListingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.renttifyScaffold,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── 1. Custom Back Button Header ─────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.sm,
                ),
                child: GestureDetector(
                  onTap: () => context.pop(),
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        AppIcons.back,
                        width: 24,
                        height: 24,
                        colorFilter: const ColorFilter.mode(
                          AppColors.textPrimaryLight,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xxs),
                      const Text(
                        'Back',
                        style: TextStyle(
                          fontFamily: AppFonts.satoshi,
                          fontSize: 21,
                          fontVariations: [FontVariation('wght', 800)],
                          color: AppColors.textPrimaryLight,
                          letterSpacing: -0.8,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── 2. Scrollable Body ───────────────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Screen Title & Subtitle
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                        ).copyWith(top: AppSpacing.xs),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Boost Your Listings',
                              style: TextStyle(
                                fontFamily: AppFonts.satoshi,
                                fontSize: 24,
                                fontVariations: [FontVariation('wght', 800)],
                                color: AppColors.textPrimaryLight,
                                letterSpacing: -0.8,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(
                              'Increase visibility, reach more users, and get more enquiries faster.',
                              style: TextStyle(
                                fontFamily: AppFonts.satoshi,
                                fontSize: 14,
                                fontVariations: const [FontVariation('wght', 500)],
                                color: AppColors.textSecondaryLight.withValues(alpha: 0.6),
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: AppSpacing.lg),

                      // Section: Your Boosting
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                        child: const Text(
                          'Your Boosting',
                          style: TextStyle(
                            fontFamily: AppFonts.satoshi,
                            fontSize: 18,
                            fontVariations: [FontVariation('wght', 800)],
                            color: AppColors.textPrimaryLight,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ),

                      const SizedBox(height: AppSpacing.xs),

                      // Boosted Card 1: Sofa
                      ManageHorizontalCard(
                        imagePath: AppImages.featuredRentals,
                        title: 'Modern Sofa for Rent',
                        status: 'LIVE',
                        price: '₹2,599',
                        location: 'Navalur, Chennai',
                        views: '655',
                        saves: '20',
                        contacts: '10',
                        isFeatured: true,
                        buttonText: 'Manage Boost',
                        onManageTap: () => context.pushNamed(AppRoutes.manageBoost),
                      ),

                      // Boosted Card 2: Sofa
                      ManageHorizontalCard(
                        imagePath: AppImages.featuredRentals,
                        title: 'Modern Sofa for Rent',
                        status: 'LIVE',
                        price: '₹2,599',
                        location: 'Navalur, Chennai',
                        views: '655',
                        saves: '20',
                        contacts: '10',
                        isFeatured: true,
                        buttonText: 'Manage Boost',
                        onManageTap: () => context.pushNamed(AppRoutes.manageBoost),
                      ),

                      // Boosted Card 3: Provider profile (Lakshmi R)
                      ManageHorizontalCard(
                        imagePath: AppImages.popularcategories,
                        title: 'Lakshmi R',
                        status: 'LIVE',
                        price: '',
                        location: 'Navalur, Chennai',
                        views: '655',
                        saves: '20',
                        contacts: '10',
                        isFeatured: true,
                        isVerified: true,
                        buttonText: 'Manage Boost',
                        tags: const ['Home Cleaning', 'Bathroom Cleaning', '+2 More'],
                        onManageTap: () => context.pushNamed(AppRoutes.manageBoost),
                      ),

                      const SizedBox(height: AppSpacing.lg),

                      // Section: Listing to Boost
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                        child: const Text(
                          'Listing to Boost',
                          style: TextStyle(
                            fontFamily: AppFonts.satoshi,
                            fontSize: 18,
                            fontVariations: [FontVariation('wght', 800)],
                            color: AppColors.textPrimaryLight,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ),

                      const SizedBox(height: AppSpacing.xs),

                      // Unboosted Card 1: Sofa
                      ManageHorizontalCard(
                        imagePath: AppImages.featuredRentals,
                        title: 'Modern Sofa for Rent',
                        status: 'LIVE',
                        price: '₹2,599',
                        location: 'Navalur, Chennai',
                        views: '655',
                        saves: '20',
                        contacts: '10',
                        isFeatured: false,
                        buttonText: 'Manage',
                        onManageTap: () => context.pushNamed(AppRoutes.manageRental),
                      ),

                      const SizedBox(height: AppSpacing.lg),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
