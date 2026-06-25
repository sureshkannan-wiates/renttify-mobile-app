import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../widgets/manage_detail_row.dart';
import '../widgets/performance_card.dart';

/// Screen for managing a specific rental service, showing its details,
/// performance metrics, images, and sticky Edit/Delete buttons.
class ManageRentalPage extends StatelessWidget {
  const ManageRentalPage({super.key});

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
              // Header with back navigation and rental ID
              _buildHeader(context),

              // Scrollable Details Content
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: AppSpacing.sm),
                      _buildSummaryCard(),
                      const SizedBox(height: AppSpacing.xl),
                      _buildSectionTitle('Performance'),
                      const SizedBox(height: AppSpacing.sm),
                      _buildPerformanceSection(),
                      const SizedBox(height: AppSpacing.sm),
                      _buildBoostBanner(),
                      const SizedBox(height: AppSpacing.lg),
                      _buildSectionTitle('Basic Details'),
                      const SizedBox(height: AppSpacing.xs),
                      _buildBasicDetails(),
                      const SizedBox(height: AppSpacing.md),
                      _buildSectionTitle('Pricing Variations'),
                      const SizedBox(height: AppSpacing.xs),
                      _buildPricingVariations(),
                      const SizedBox(height: AppSpacing.md),
                      _buildSectionTitle('Location'),
                      const SizedBox(height: AppSpacing.xs),
                      _buildLocation(),
                      const SizedBox(height: AppSpacing.md),
                      _buildSectionTitle('Images'),
                      const SizedBox(height: AppSpacing.xs),
                      _buildImagesGrid(),
                      const SizedBox(height: AppSpacing.xxl),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomActions(context),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.lg,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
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
                const SizedBox(width: AppSpacing.xs),
                const SizedBox(width: AppSpacing.xs),
                const Text(
                  '#RENT5568S4',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 21,
                    fontVariations: [FontVariation('wght', 800)],
                    color: AppColors.textSecondaryLight,
                    letterSpacing: -0.8,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: Image.asset(
            AppImages.featuredRentals,
            width: 120,
            height: 120,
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
                  fontSize: 17,
                  fontVariations: [FontVariation('wght', 800)],
                  color: AppColors.textSecondaryLight,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    child: SvgPicture.asset(
                      AppIcons.calendarIcon,
                      width: 15,
                      height: 15,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xxs),
                  Text(
                    'Listed on: May, 03 2025 08:12 AM',
                    style: TextStyle(
                      fontFamily: AppFonts.satoshi,
                      fontSize: 13,
                      fontVariations: const [FontVariation('wght', 600)],
                      color: AppColors.textSecondaryLight,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.statusLive.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(38),
                  border: Border.all(
                    color: AppColors.statusLive,
                    width: 1.0,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: AppColors.statusLive,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      'LIVE',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 12,
                        fontVariations: [FontVariation('wght', 700)],
                        color: AppColors.statusLive,
                        letterSpacing: -0.8,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 24,
        fontVariations: [FontVariation('wght', 800)],
        color: AppColors.textSecondaryLight,
        letterSpacing: -0.8,
      ),
    );
  }

  Widget _buildPerformanceSection() {
    return Column(
      children: [
        _buildPerformanceCard(
          iconPath: AppIcons.managementView,
          iconBgColor: AppColors.performanceCardBg2.withValues(alpha: 0.05),
          value: '699',
          label: 'Total Views',
        ),
        _buildPerformanceCard(
          iconPath: AppIcons.managementHeart,
          iconBgColor: AppColors.savesChipBgColor.withValues(alpha: 0.05),
          value: '30',
          label: 'Total Saves',
        ),
        _buildPerformanceCard(
          iconPath: AppIcons.managementCall,
          iconBgColor: AppColors.performanceCardBg.withValues(alpha: 0.1),
          value: '54',
          label: 'Contacts Clicked',
        ),
      ],
    );
  }

  Widget _buildPerformanceCard({
    required String iconPath,
    required Color iconBgColor,
    required String value,
    required String label,
  }) {
    return PerformanceCard(
      iconPath: iconPath,
      iconBgColor: iconBgColor,
      value: value,
      label: label,
    );
  }

  Widget _buildBoostBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md + AppSpacing.xxs,
          vertical: AppSpacing.md + AppSpacing.xs),
      decoration: BoxDecoration(
        color: AppColors.performanceCardBg3,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: AppColors.performanceCardBg.withValues(alpha: 0.05),
          width: 1.0,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              SvgPicture.asset(
                AppIcons.thunderBolt,
                width: 20,
                height: 30,
              ),
              const SizedBox(width: AppSpacing.xs + 2),
              const Expanded(
                child: Text(
                  'Boost your listing to reach more people and get more responses',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 15,
                    fontVariations: [FontVariation('wght', 600)],
                    color: AppColors.performanceCardBg,
                    height: 1.2,
                    letterSpacing: -0.8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md + AppSpacing.xxs, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: AppColors.performanceCardBg,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppIcons.boostListing,
                  width: 17,
                  height: 17,
                ),
                const SizedBox(width: 6),
                const Text(
                  'Boost Now',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 15,
                    fontVariations: [FontVariation('wght', 800)],
                    color: AppColors.performanceCardBg,
                    letterSpacing: -0.8,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBasicDetails() {
    return Column(
      children: const [
        ManageDetailRow(label: 'Listing Title', value: 'Modern Sofa for Rent'),
        ManageDetailRow(label: 'Type', value: 'Rental'),
        ManageDetailRow(label: 'Category', value: 'Furniture'),
        ManageDetailRow(label: 'Subcategory', value: 'Sofa'),
        ManageDetailRow(
          label: 'Description',
          value:
              'Comfortable and stylish sofa available for rent. Ideal for living rooms, offices, or short-term stays. Well-maintained with clean upholstery and sturdy build.',
        ),
      ],
    );
  }

  Widget _buildPricingVariations() {
    return Column(
      children: const [
        ManageDetailRow(label: 'Variant 1', value: '₹1,000 / 1 Month'),
        ManageDetailRow(label: 'Variant 2', value: '₹1,750 / 2 Months'),
        ManageDetailRow(label: 'Variant 3', value: '₹2,500 / 3 Months'),
        ManageDetailRow(label: 'Variant 4', value: '₹2,999 / 4 Months'),
      ],
    );
  }

  Widget _buildLocation() {
    return Column(
      children: const [
        ManageDetailRow(label: 'Area / Locality', value: 'Navalur, OMR Road'),
        ManageDetailRow(label: 'District', value: 'Chennai'),
        ManageDetailRow(label: 'State', value: 'Tamil Nadu'),
      ],
    );
  }

  Widget _buildImagesGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSpacing.sm,
        mainAxisSpacing: AppSpacing.sm,
        childAspectRatio: 1.0,
      ),
      itemCount: 5,
      itemBuilder: (context, index) {
        final image = index % 2 == 0
            ? AppImages.featuredRentals
            : AppImages.featuredRentals1;
        return ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: Image.asset(
            image,
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.lg,
        bottom: MediaQuery.of(context).padding.bottom + AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: AppColors.borderLight,
            width: 1.0,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFF3F3F3).withValues(alpha: 0.5),
            spreadRadius: 2,
            blurRadius: 15,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {},
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.renttifyBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  border: Border.all(
                    color: AppColors.renttifyBlue.withValues(alpha: 0.1),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      AppIcons.editPenIcon,
                      width: 18,
                      height: 18,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    const Text(
                      'Edit',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 17,
                        fontVariations: [FontVariation('wght', 800)],
                        color: AppColors.renttifyBlue,
                        letterSpacing: -0.8,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: GestureDetector(
              onTap: () {},
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  border: Border.all(
                    color: AppColors.savesChipBgColor,
                    width: 1.5,
                  ),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Delete',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 17,
                    fontVariations: [FontVariation('wght', 800)],
                    color: AppColors.savesChipBgColor,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
