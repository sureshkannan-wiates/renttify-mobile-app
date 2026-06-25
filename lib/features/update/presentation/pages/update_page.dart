import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:renttify/common/widgets/renttify_button.dart';
import 'package:renttify/core/constants/app_images.dart';
import 'package:renttify/core/theme/app_theme.dart';

class UpdatePage extends StatelessWidget {
  const UpdatePage({super.key, required this.nextPath});

  final String nextPath;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Column(
                  children: [
                    const SizedBox(height: AppSpacing.xl),
                    // Illustration Image
                    Image.asset(
                      AppImages.mustUpdate,
                      width: screenWidth * 0.75,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: AppSpacing.xs),

                    // Title
                    Text(
                      'New Update Available',
                      style: AppTextTheme.satoshiDisplayMedium(
                        color: AppColors.textSecondaryLight,
                      ).copyWith(
                          fontSize: 27,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.xs),

                    // Subtitle
                    Text(
                      'Enjoy faster bookings, improved features, and a\nsmoother Rentitify experience.',
                      style: AppTextTheme.satoshiBodyMedium(
                        color: Colors.black.withValues(alpha: 0.6),
                      ).copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 17,
                        letterSpacing: -0.5,
                        height: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.xl),

                    // Features List Card
                    Container(
                      padding: const EdgeInsets.all(1), // Gradient border width
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.xl),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white,
                            AppColors.renttifyBlue,
                            Colors.white,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color:
                                AppColors.renttifyBlue.withValues(alpha: 0.03),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceLight,
                          borderRadius: BorderRadius.circular(AppRadius.xl - 1),
                        ),
                        child: const Column(
                          children: [
                            _FeatureItem(
                              title: 'Faster booking experience',
                              description:
                                  'Find and book rentals or services with a smoother flow.',
                            ),
                            SizedBox(height: AppSpacing.sm),
                            _FeatureItem(
                              title: 'Improved rental listings',
                              description:
                                  'Explore better product details and updated information.',
                            ),
                            SizedBox(height: AppSpacing.sm),
                            _FeatureItem(
                              title: 'Easier service discovery',
                              description:
                                  'Connect with trusted providers around your location.',
                            ),
                            SizedBox(height: AppSpacing.sm),
                            _FeatureItem(
                              title: 'Better profile management',
                              description:
                                  'Update and manage your details more easily.',
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                  ],
                ),
              ),
            ),

            // Action Buttons
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RenttifyButton(
                    label: 'Skip Now',
                    isOutlined: true,
                    textColor: AppColors.textPrimaryLight,
                    onTap: () {
                      context.go(nextPath);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  RenttifyButton(
                    label: 'Update Now',
                    onTap: () {
                      // TODO: Handle update action
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureItem extends StatelessWidget {
  const _FeatureItem({
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.check_circle_outline,
          color: AppColors.renttifyBlue,
          size: 20,
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextTheme.satoshiLabel(
                  color: Colors.black,
                ).copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                description,
                style: AppTextTheme.satoshiBodyMedium(
                  color: Colors.black.withValues(alpha: 0.8),
                ).copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.5,
                  height: 1,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
