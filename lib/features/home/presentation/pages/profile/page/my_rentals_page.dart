import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/router/app_router.dart';
import '../../../../../../common/widgets/app_back_nav_bar.dart';
import '../widgets/manage_horizontal_card.dart';

/// Screen listing all rental services the user offers, featuring custom
/// status cards and a floating "+ New" button to create new listings.
class MyRentalsPage extends StatelessWidget {
  const MyRentalsPage({super.key});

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
              const AppBackNavBar(),

              // ── 2. Screen Title & Subtitle ───────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                ).copyWith(top: AppRadius.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Rentals You Offer',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 19,
                        fontVariations: [FontVariation('wght', 800)],
                        color: AppColors.textSecondaryLight,
                        letterSpacing: -0.8,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      'These are the rental services you provide',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 16,
                        fontVariations: const [FontVariation('wght', 500)],
                        color:
                            AppColors.textSecondaryLight.withValues(alpha: 0.6),
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xs),

              // ── 3. Scrollable Listings ───────────────────────────────────────
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(
                      bottom: 80.0), // Padding to clear the FAB
                  children: [
                    // Mock Card 1: LIVE & Featured
                    ManageHorizontalCard(
                      imagePath: AppImages.featuredRentals,
                      title: 'Modern Sofa for Rent',
                      status: 'LIVE',
                      isFeatured: true,
                      price: '₹2,599',
                      location: 'Navalur, Chennai',
                      views: '655',
                      saves: '20',
                      contacts: '10',
                      onManageTap: () =>
                          context.pushNamed(AppRoutes.manageRental),
                    ),
                    // Mock Card 2: REJECTED
                    ManageHorizontalCard(
                      imagePath: AppImages.featuredRentals,
                      title: 'Modern Sofa for Rent',
                      status: 'REJECTED',
                      isFeatured: false,
                      price: '₹2,599',
                      location: 'Navalur, Chennai',
                      views: '655',
                      saves: '20',
                      contacts: '10',
                      onManageTap: () =>
                          context.pushNamed(AppRoutes.manageRental),
                    ),
                    // Mock Card 3: LIVE & Featured
                    ManageHorizontalCard(
                      imagePath: AppImages.featuredRentals,
                      title: 'Modern Sofa for Rent',
                      status: 'LIVE',
                      isFeatured: true,
                      price: '₹2,599',
                      location: 'Navalur, Chennai',
                      views: '655',
                      saves: '20',
                      contacts: '10',
                      onManageTap: () =>
                          context.pushNamed(AppRoutes.manageRental),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // FAB Button
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(
              bottom: AppSpacing.md, right: AppSpacing.xs),
          child: FloatingActionButton.extended(
            extendedPadding:
                EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 0),
            onPressed: () => context.pushNamed(AppRoutes.addRental),
            backgroundColor: AppColors.renttifyBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  AppIcons.plusNew,
                  width: 20,
                  height: 20,
                ),
                SizedBox(width: 8),
                Text(
                  'New',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 15,
                    fontVariations: [FontVariation('wght', 800)],
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
