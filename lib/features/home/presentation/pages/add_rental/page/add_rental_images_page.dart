import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/widgets/app_back_nav_bar.dart';
import '../../../../../../common/widgets/dashed_add_button.dart';
import '../../../../../../common/widgets/renttify_button.dart';
import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/router/app_router.dart';
import '../widgets/add_rental_step_indicator.dart';
import '../widgets/dashed_border_painter.dart';

/// Screen to add a new rental listing, focusing on step 3: Images & Gallery.
class AddRentalImagesPage extends StatefulWidget {
  const AddRentalImagesPage({super.key});

  @override
  State<AddRentalImagesPage> createState() => _AddRentalImagesPageState();
}

class _AddRentalImagesPageState extends State<AddRentalImagesPage> {
  // Initial active images list.
  final List<String> _images = [
    AppImages.featuredRentals,
    AppImages.featuredRentals1,
    AppImages.featuredRentals,
    AppImages.featuredRentals1,
  ];

  void _uploadImage() {
    setState(() {
      // Alternatingly add one of the two featured rental image assets
      if (_images.length % 2 == 0) {
        _images.add(AppImages.featuredRentals);
      } else {
        _images.add(AppImages.featuredRentals1);
      }
    });
  }

  void _deleteImage(int index) {
    setState(() {
      _images.removeAt(index);
    });
  }

  void _handleSubmit() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Rental Listing Submitted Successfully!'),
        backgroundColor: AppColors.success,
      ),
    );
    context.go(AppRoutes.homePath);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.renttifyScaffold,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.xl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => context.pop(),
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
                          fontVariations: [FontVariation('wght', 700)],
                          color: AppColors.textPrimaryLight,
                          letterSpacing: -0.8,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                const Text(
                  'Add New Rental Listing',
                  style: TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 19,
                    fontVariations: [FontVariation('wght', 800)],
                    color: AppColors.textSecondaryLight,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  'These are the services you provide',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 16,
                    fontVariations: const [FontVariation('wght', 500)],
                    color: AppColors.aboutTitle.withValues(alpha: 0.5),
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                // Pass currentStep: 2 so circle 3 shows as orange (active/pending)
                // and circles 1 and 2 are green (completed).
                const AddRentalStepIndicator(currentStep: 2),
                const SizedBox(height: AppSpacing.lg),
                const Text(
                  'Gallery',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 22,
                    fontVariations: [FontVariation('wght', 800)],
                    color: AppColors.aboutTitle,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                if (_images.isEmpty)
                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.symmetric(vertical: AppSpacing.xl),
                    alignment: Alignment.center,
                    child: Text(
                      'No images added yet.',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 16,
                        fontVariations: const [FontVariation('wght', 500)],
                        color:
                            AppColors.textSecondaryLight.withValues(alpha: 0.5),
                      ),
                    ),
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _images.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: AppSpacing.md,
                      mainAxisSpacing: AppSpacing.md,
                      childAspectRatio: 1.0,
                    ),
                    itemBuilder: (context, index) {
                      final imagePath = _images[index];
                      return Stack(
                        children: [
                          Positioned.fill(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(AppRadius.md),
                              child: Image.asset(
                                imagePath,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            top: AppSpacing.xs,
                            right: AppSpacing.xs,
                            child: GestureDetector(
                              onTap: () => _deleteImage(index),
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.delete_outline_rounded,
                                    color: AppColors.error,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                const SizedBox(height: AppSpacing.md),
                DashedAddButton(
                  label: 'Upload File',
                  onTap: _uploadImage,
                ),
                const SizedBox(height: AppSpacing.xxl),
                RenttifyButton(
                  label: 'Submit',
                  onTap: _handleSubmit,
                ),
                const SizedBox(height: AppSpacing.md),
                RenttifyButton(
                  label: 'Cancel',
                  isOutlined: true,
                  onTap: () => context.pop(),
                ),
                const SizedBox(height: AppSpacing.xxl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
