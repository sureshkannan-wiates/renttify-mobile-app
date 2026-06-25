import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_fonts.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../common/widgets/app_back_nav_bar.dart';
import '../../../../common/widgets/renttify_text_field.dart';
import '../../../../common/widgets/renttify_button.dart';
import '../../../../common/widgets/renttify_secondary_button.dart';

class AddServiceBasicInfoPage extends StatefulWidget {
  const AddServiceBasicInfoPage({super.key});

  @override
  State<AddServiceBasicInfoPage> createState() =>
      _AddServiceBasicInfoPageState();
}

class _AddServiceBasicInfoPageState extends State<AddServiceBasicInfoPage> {
  final TextEditingController _fullNameController =
      TextEditingController(text: 'Lakshmi R');
  final TextEditingController _experienceController =
      TextEditingController(text: '5');
  final TextEditingController _emailController =
      TextEditingController(text: 'lakshmi.r@gmail.com');
  final TextEditingController _phoneController =
      TextEditingController(text: '+91 98765 43210');
  final TextEditingController _bioController = TextEditingController(
      text:
          'I provide professional and reliable home care services with 5+ years of experience. I am dedicated to delivering high-quality cleaning and household support with complete trust and satisfaction.');
  final TextEditingController _locationController = TextEditingController(
      text: '15/4F, north car street, Navalur, OMR, Chennai, Tamil N');

  @override
  void dispose() {
    _fullNameController.dispose();
    _experienceController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _locationController.dispose();
    super.dispose();
  }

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
              const AppBackNavBar(),
              Expanded(
                child: SingleChildScrollView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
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

                      // Basic Information Section
                      const Text(
                        'Basic Information',
                        style: TextStyle(
                          fontFamily: AppFonts.satoshi,
                          fontSize: 18,
                          fontVariations: [FontVariation('wght', 800)],
                          color: AppColors.textSecondaryLight,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Profile Photo Upload Box
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.borderLight),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: const Color(0xFFE5EEFF),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  AppIcons.profileIcon,
                                  width: 24,
                                  height: 24,
                                  colorFilter: const ColorFilter.mode(
                                    AppColors.renttifyBlue,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Add Profile Photo',
                                    style: TextStyle(
                                      fontFamily: AppFonts.satoshi,
                                      fontSize: 15,
                                      fontVariations: [
                                        FontVariation('wght', 700)
                                      ],
                                      color: AppColors.textSecondaryLight,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Help others recognize you',
                                    style: TextStyle(
                                      fontFamily: AppFonts.satoshi,
                                      fontSize: 12,
                                      fontVariations: const [
                                        FontVariation('wght', 500)
                                      ],
                                      color: AppColors.textTertiaryLight,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: AppColors.borderLight, width: 1),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  AppIcons.editPenIcon,
                                  width: 14,
                                  height: 14,
                                  colorFilter: const ColorFilter.mode(
                                    AppColors.renttifyBlue,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),

                      RenttifyTextField(
                        label: 'Full Name',
                        controller: _fullNameController,
                      ),
                      const SizedBox(height: AppSpacing.md),

                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: RenttifyTextField(
                              label: 'Experience',
                              controller: _experienceController,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            flex: 1,
                            child: _buildDropdownField(
                              label: '',
                              value: 'Years',
                              items: ['Years', 'Months'],
                              isCompact: true,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),

                      RenttifyTextField(
                        label: 'Email ID',
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: AppSpacing.md),

                      RenttifyTextField(
                        label: 'Phone Number',
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: AppSpacing.md),

                      _buildDropdownField(
                        label: 'Languages Known',
                        value: 'English',
                        items: ['English', 'Tamil', 'Hindi'],
                        customContent: Row(
                          children: [
                            _buildLanguageChip('Tamil'),
                            const SizedBox(width: 8),
                            _buildLanguageChip('English'),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      _buildDropdownField(
                        label: 'Gender',
                        value: 'Female',
                        items: ['Male', 'Female', 'Other'],
                      ),
                      const SizedBox(height: AppSpacing.md),

                      RenttifyTextField(
                        label: 'Short Bio',
                        controller: _bioController,
                        maxLines: 4,
                        trailingLabel: const Text(
                          '158/300',
                          style: TextStyle(
                            fontFamily: AppFonts.satoshi,
                            fontSize: 12,
                            fontVariations: [FontVariation('wght', 500)],
                            color: AppColors.textTertiaryLight,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // Professional Information Section
                      const Text(
                        'Professional Information',
                        style: TextStyle(
                          fontFamily: AppFonts.satoshi,
                          fontSize: 18,
                          fontVariations: [FontVariation('wght', 800)],
                          color: AppColors.textSecondaryLight,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      _buildDropdownField(
                        label: 'Work Type',
                        value: 'Full Time',
                        items: ['Full Time', 'Part Time'],
                      ),
                      const SizedBox(height: AppSpacing.md),

                      _buildDropdownField(
                        label: 'Team Size',
                        value: 'Individual',
                        items: ['Individual', '2-5', '5+'],
                      ),
                      const SizedBox(height: AppSpacing.md),

                      RenttifyTextField(
                        label: 'Location',
                        controller: _locationController,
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
                        context.pushNamed(AppRoutes.addServiceAreas);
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

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    bool isCompact = false,
    Widget? customContent,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty) ...[
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Satoshi',
              fontSize: 17,
              fontVariations: [FontVariation('wght', 500)],
              color: AppColors.textSecondaryLight,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.borderLight, width: 1.2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: customContent ??
                    Text(
                      value,
                      style: const TextStyle(
                        fontFamily: 'Satoshi',
                        fontSize: 17,
                        fontVariations: [FontVariation('wght', 500)],
                        color: AppColors.textPrimaryLight,
                        letterSpacing: -0.5,
                      ),
                    ),
              ),
              const Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.textTertiaryLight,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLanguageChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: AppFonts.satoshi,
              fontSize: 13,
              fontVariations: [FontVariation('wght', 500)],
              color: AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.cancel_outlined,
              size: 14, color: AppColors.textTertiaryLight),
        ],
      ),
    );
  }
}
