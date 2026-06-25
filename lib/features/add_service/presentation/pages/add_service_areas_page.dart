import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_fonts.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../common/widgets/app_back_nav_bar.dart';
import '../../../../common/widgets/renttify_button.dart';
import '../../../../common/widgets/dashed_add_button.dart';
import '../widgets/add_service_area_bottom_sheet.dart';

class AddServiceAreasPage extends StatefulWidget {
  const AddServiceAreasPage({super.key});

  @override
  State<AddServiceAreasPage> createState() => _AddServiceAreasPageState();
}

class _AddServiceAreasPageState extends State<AddServiceAreasPage> {
  final List<String> _areas = ['Navalur', 'OMR', 'Sholinganallur', 'Perungudi'];

  void _showAddAreaBottomSheet() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddServiceAreaBottomSheet(),
    );

    if (result != null && result.isNotEmpty && !_areas.contains(result)) {
      setState(() {
        _areas.add(result);
      });
    }
  }

  void _removeArea(String area) {
    setState(() {
      _areas.remove(area);
    });
  }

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
                            color: const Color(0xFFE96F01)),
                        _buildStepCircle(
                            number: '4',
                            label: 'Gallery',
                            color: const Color(0xFFE96F01)),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),

                    // Service Areas Section
                    const Text(
                      'Service Areas',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 18,
                        fontVariations: [FontVariation('wght', 800)],
                        color: AppColors.textSecondaryLight,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),

                    // List of Areas
                    ..._areas.map((area) => _buildAreaItem(area)),

                    const SizedBox(height: AppSpacing.sm),

                    // Add another area button
                    DashedAddButton(
                      label: 'Add another area',
                      onTap: _showAddAreaBottomSheet,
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
                    label: 'Save & Continue',
                    onTap: () {
                      context.pushNamed(AppRoutes.addServiceAvailability);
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

  Widget _buildAreaItem(String area) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.borderLight, width: 1.2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            area,
            style: const TextStyle(
              fontFamily: AppFonts.satoshi,
              fontSize: 16,
              fontVariations: [FontVariation('wght', 500)],
              color: AppColors.textPrimaryLight,
            ),
          ),
          GestureDetector(
            onTap: () => _removeArea(area),
            child: const Icon(
              Icons.cancel_outlined,
              color: AppColors.textPrimaryLight,
              size: 20,
            ),
          ),
        ],
      ),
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
