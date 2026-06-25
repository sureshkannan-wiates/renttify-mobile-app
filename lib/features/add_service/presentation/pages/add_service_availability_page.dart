import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_fonts.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../common/widgets/app_back_nav_bar.dart';
import '../../../../common/widgets/renttify_button.dart';
import '../../../../core/router/app_router.dart';

class AddServiceAvailabilityPage extends StatefulWidget {
  const AddServiceAvailabilityPage({super.key});

  @override
  State<AddServiceAvailabilityPage> createState() =>
      _AddServiceAvailabilityPageState();
}

class _AddServiceAvailabilityPageState
    extends State<AddServiceAvailabilityPage> {
  // Mock states to simulate the UI from the design
  // Weekdays is unconfigured (null)
  String? _weekdaysValue;
  // Weekends is configured
  String? _weekendsValue = '09:00 AM - 05:00 PM';
  // Leave is configured
  String? _leaveValue = 'Monday, Thursday';

  void _toggleWeekdays() {
    setState(() {
      _weekdaysValue =
          _weekdaysValue == null ? '09:00 AM - 06:00 PM' : null;
    });
  }

  void _toggleWeekends() {
    setState(() {
      _weekendsValue =
          _weekendsValue == null ? '09:00 AM - 05:00 PM' : null;
    });
  }

  void _toggleLeave() {
    setState(() {
      _leaveValue = _leaveValue == null ? 'Monday, Thursday' : null;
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

                    // Availability Section
                    const Text(
                      'Availability',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 18,
                        fontVariations: [FontVariation('wght', 800)],
                        color: AppColors.textSecondaryLight,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),

                    // Cards
                    _buildAvailabilityCard(
                      title: 'Weekdays',
                      value: _weekdaysValue,
                      onTap: _toggleWeekdays,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _buildAvailabilityCard(
                      title: 'Weekends',
                      value: _weekendsValue,
                      onTap: _toggleWeekends,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _buildAvailabilityCard(
                      title: 'Leave',
                      value: _leaveValue,
                      onTap: _toggleLeave,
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
                      context.pushNamed(AppRoutes.addServiceGallery);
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

  Widget _buildAvailabilityCard({
    required String title,
    required String? value,
    required VoidCallback onTap,
  }) {
    final isConfigured = value != null && value.isNotEmpty;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: 20,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLight, width: 1.2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: const TextStyle(
                fontFamily: AppFonts.satoshi,
                fontSize: 15,
                fontVariations: [FontVariation('wght', 500)],
                color: AppColors.textPrimaryLight,
              ),
            ),
          ),
          if (isConfigured)
            Expanded(
              flex: 4,
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 14,
                  fontVariations: [FontVariation('wght', 500)],
                  color: AppColors.textPrimaryLight,
                ),
              ),
            ),
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Center(
                child: isConfigured
                    ? SvgPicture.asset(
                        AppIcons.editPenIcon,
                        width: 14,
                        height: 14,
                        colorFilter: const ColorFilter.mode(
                          AppColors.textSecondaryLight,
                          BlendMode.srcIn,
                        ),
                      )
                    : const Icon(
                        Icons.add,
                        size: 18,
                        color: AppColors.textSecondaryLight,
                      ),
              ),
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
