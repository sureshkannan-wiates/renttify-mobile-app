import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_fonts.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../common/widgets/app_back_nav_bar.dart';

class AddServiceProfilePage extends StatelessWidget {
  const AddServiceProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.renttifyScaffold,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppBackNavBar(),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: AppColors.borderLight,
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Expanded(
                            child: Text(
                              'Complete Your Service Profile',
                              style: TextStyle(
                                fontFamily: AppFonts.satoshi,
                                fontSize: 19,
                                fontVariations: [FontVariation('wght', 800)],
                                color: AppColors.textSecondaryLight,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF4E0),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Text(
                              '60%',
                              style: TextStyle(
                                fontFamily: AppFonts.satoshi,
                                fontSize: 13,
                                fontVariations: [FontVariation('wght', 800)],
                                color: Color(0xFFE96F01),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Progress Bar
                      Stack(
                        children: [
                          Container(
                            height: 6,
                            decoration: BoxDecoration(
                              color: AppColors.borderLight,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          Container(
                            height: 6,
                            width: MediaQuery.of(context).size.width * 0.5, // Approx 60% of card
                            decoration: BoxDecoration(
                              color: AppColors.renttifyBlue,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // Steps
                      _buildStepItem(
                        title: 'Basic Info',
                        isCompleted: true,
                        isLast: false,
                      ),
                      _buildStepItem(
                        title: 'Service Areas',
                        isCompleted: true,
                        isLast: false,
                      ),
                      _buildStepItem(
                        title: 'Availability',
                        isCompleted: true,
                        isLast: false,
                      ),
                      _buildStepItem(
                        title: 'Gallery',
                        isCompleted: false,
                        isLast: true,
                      ),

                      const SizedBox(height: AppSpacing.xl),

                      // Complete Button
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: () {
                            context.pushNamed(AppRoutes.addServiceBasicInfo);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.addButton,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Complete Profile >>',
                            style: TextStyle(
                              fontFamily: AppFonts.satoshi,
                              fontSize: 16,
                              fontVariations: [FontVariation('wght', 800)],
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepItem({
    required String title,
    required bool isCompleted,
    required bool isLast,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCompleted
                      ? const Color(0xFFE8F6ED)
                      : const Color(0xFFFFF8F2),
                ),
                child: Center(
                  child: isCompleted
                      ? const Icon(
                          Icons.check_circle,
                          color: Color(0xFF067914),
                          size: 20,
                        )
                      : const Icon(
                          Icons.info,
                          color: Color(0xFFE96F01),
                          size: 20,
                        ),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 1,
                    color: AppColors.borderLight,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                  ),
                ),
            ],
          ),
          const SizedBox(width: AppSpacing.md),
          Padding(
            padding: EdgeInsets.only(top: 4, bottom: isLast ? 0 : 32),
            child: Text(
              title,
              style: const TextStyle(
                fontFamily: AppFonts.satoshi,
                fontSize: 17,
                fontVariations: [FontVariation('wght', 800)],
                color: AppColors.textSecondaryLight,
                letterSpacing: -0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
