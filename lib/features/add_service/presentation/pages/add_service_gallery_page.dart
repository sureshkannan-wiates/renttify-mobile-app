import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_fonts.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../common/widgets/app_back_nav_bar.dart';
import '../../../../common/widgets/renttify_button.dart';
import '../../../../common/widgets/dashed_add_button.dart';
import '../../../../core/router/app_router.dart';

class AddServiceGalleryPage extends StatelessWidget {
  const AddServiceGalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.renttifyScaffold,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppBackNavBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppSpacing.sm),
                    const Text(
                      'Profile Setup',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 22,
                        fontVariations: [FontVariation('wght', 800)],
                        color: AppColors.textSecondaryLight,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'These are the services you provide',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 14,
                        fontVariations: [FontVariation('wght', 500)],
                        color: AppColors.textTertiaryLight,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    // Stepper
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStepCircle(
                            number: '1',
                            label: 'Basic Info',
                            color: const Color(0xFF067914)),
                        _buildStepCircle(
                            number: '2',
                            label: 'Service Areas',
                            color: const Color(0xFF067914)),
                        _buildStepCircle(
                            number: '3',
                            label: 'Availability',
                            color: const Color(0xFF067914)),
                        _buildStepCircle(
                            number: '4',
                            label: 'Gallery',
                            color: const Color(
                                0xFFE96F01)), // Highlighted as current/pending
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),

                    // Documents Section
                    const Text(
                      'Documents',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 18,
                        fontVariations: [FontVariation('wght', 800)],
                        color: AppColors.textSecondaryLight,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _buildDocumentCard('Aadhar Card'),
                    const SizedBox(height: AppSpacing.sm),
                    _buildDocumentCard('PAN Card'),
                    const SizedBox(height: AppSpacing.sm),
                    _buildDocumentCard('Other Document'),
                    const SizedBox(height: AppSpacing.xl),

                    // Gallery Section
                    const Text(
                      'Gallery',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 18,
                        fontVariations: [FontVariation('wght', 800)],
                        color: AppColors.textSecondaryLight,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),

                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: AppSpacing.sm,
                      crossAxisSpacing: AppSpacing.sm,
                      childAspectRatio: 1.0,
                      children: [
                        _buildGalleryImage(AppImages.featuredRentals),
                        _buildGalleryImage(AppImages.trendingServices),
                        _buildGalleryImage(AppImages.trendingServices1),
                        _buildGalleryImage(
                            AppImages.featuredRentals1), // Reusing placeholder
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),

                    DashedAddButton(
                      label: 'Upload File',
                      onTap: () {},
                    ),
                    const SizedBox(height: AppSpacing.xl),
                  ],
                ),
              ),
            ),
            // Bottom Buttons
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: AppColors.borderLight),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RenttifyButton(
                    label: 'Submit Profile',
                    onTap: () {
                      // Final submission -> likely goes to home or success page
                      context.go(AppRoutes.homePath);
                    },
                    height: 52,
                    fontSize: 16,
                    borderRadius: 12,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  RenttifyButton(
                    label: 'Cancel',
                    onTap: () => context.pop(),
                    isOutlined: true,
                    height: 52,
                    fontSize: 16,
                    borderRadius: 12,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentCard(String title) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLight, width: 1.2),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: AppFonts.satoshi,
              fontSize: 15,
              fontVariations: [FontVariation('wght', 800)],
              color: AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Upload Front & Back (JPG, PNG or PDF)',
            style: TextStyle(
              fontFamily: AppFonts.satoshi,
              fontSize: 12,
              fontVariations: [FontVariation('wght', 500)],
              color: AppColors.textTertiaryLight,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.renttifyScaffold, // light grey background
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.borderLight),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(
                  Icons.add_circle_outline_rounded,
                  color: AppColors.renttifyBlue,
                  size: 18,
                ),
                SizedBox(width: 8),
                Text(
                  'Upload File',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 14,
                    fontVariations: [FontVariation('wght', 800)],
                    color: AppColors.renttifyBlue,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGalleryImage(String imagePath) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              AppIcons.delete,
              width: 16,
              height: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStepCircle({
    required String number,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
          ),
          child: Center(
            child: Text(
              number,
              style: const TextStyle(
                fontFamily: AppFonts.satoshi,
                fontSize: 14,
                fontVariations: [FontVariation('wght', 800)],
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontFamily: AppFonts.satoshi,
            fontSize: 12,
            fontVariations: [FontVariation('wght', 500)],
            color: AppColors.textSecondaryLight,
          ),
        ),
      ],
    );
  }
}
