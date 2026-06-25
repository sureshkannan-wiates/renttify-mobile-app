import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../common/widgets/renttify_text_field.dart';
import '../../../../../common/widgets/renttify_button.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/constants/text_constants.dart';
import '../../../../../core/router/app_router.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../application/create_profile_state.dart';
import '../widgets/avatar_picker.dart';
import '../widgets/create_profile_cta_card.dart';
import '../widgets/profile_page_header.dart';

/// Create / Edit Profile page.
///
/// If [isEditMode] is false, acts as the create profile step after OTP.
/// If true, acts as the profile editing page accessible from the profile section.
class CreateProfilePage extends ConsumerStatefulWidget {
  const CreateProfilePage({
    super.key,
    required this.phone,
    required this.dialCode,
    this.isEditMode = false,
  });

  final String phone;
  final String dialCode;
  final bool isEditMode;

  @override
  ConsumerState<CreateProfilePage> createState() => _CreateProfilePageState();
}

class _CreateProfilePageState extends ConsumerState<CreateProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneFocusNode = FocusNode();
  String? _selectedLocation;

  @override
  void initState() {
    super.initState();
    // Pre-fill phone once the widget is mounted
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(createProfileNotifierProvider.notifier)
          .setPhoneNumber('${widget.dialCode} ${widget.phone}');
          
      if (widget.isEditMode) {
        // Pre-fill existing data if in edit mode
        final state = ref.read(createProfileNotifierProvider);
        if (state.fullName.isNotEmpty) {
          _nameController.text = state.fullName;
        }
        if (state.email.isNotEmpty) {
          _emailController.text = state.email;
        }
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(createProfileNotifierProvider);

    // ── Navigate to profile completed success page on success (only for create mode) ──
    ref.listen(createProfileNotifierProvider, (prev, next) {
      if (!widget.isEditMode && prev != null && !prev.isSuccess && next.isSuccess) {
        context.go(AppRoutes.profileSuccessPath);
      }
    });

    return Scaffold(
      backgroundColor: AppColors.renttifyScaffold,
      // ── Bottom CTA ──────────────────────────────────────────────
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.xs,
            AppSpacing.md,
            AppSpacing.md,
          ),
          child: widget.isEditMode
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    RenttifyButton(
                      label: 'Update',
                      onTap: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          // Update logic here, for now simulate success or pop
                          context.pop();
                        }
                      },
                      height: 56,
                      borderRadius: AppRadius.md,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    RenttifyButton(
                      label: 'Cancel',
                      onTap: () => context.pop(),
                      isOutlined: true,
                      textColor: AppColors.textPrimaryLight,
                      borderColor: const Color(0xFFE5E7EB),
                      height: 56,
                      borderRadius: AppRadius.md,
                    ),
                  ],
                )
              : CreateProfileCtaCard(
                  isLoading: state.isLoading,
                  isEnabled: state.isFormValid,
                  onTap: _onCreateProfile,
                ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xl,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header ───────────────────────────────────────────
                if (widget.isEditMode)
                  GestureDetector(
                    onTap: () => context.pop(),
                    behavior: HitTestBehavior.opaque,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          AppIcons.circleArrowLeftSettings,
                          width: 24,
                          height: 24,
                          colorFilter: const ColorFilter.mode(
                            AppColors.textPrimaryLight,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        const Text(
                          'Back',
                          style: TextStyle(
                            fontFamily: 'Satoshi',
                            fontSize: 18,
                            fontVariations: [FontVariation('wght', 800)],
                            color: AppColors.textPrimaryLight,
                          ),
                        ),
                      ],
                    ),
                  )
                else ...[
                  const ProfilePageHeader(),
                  const SizedBox(height: AppSpacing.xl + AppSpacing.sm),
                  Text(
                    TextConstants.createProfileTitle,
                    style: const TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 27,
                      fontVariations: [FontVariation('wght', 800)],
                      color: AppColors.textSecondaryLight,
                      height: 1.2,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    TextConstants.createProfileSubtitle,
                    style: const TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 16,
                      fontVariations: [FontVariation('wght', 500)],
                      color: AppColors.textTertiaryLight,
                      height: 1.5,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],

                SizedBox(height: widget.isEditMode ? AppSpacing.xxl : AppSpacing.xl),

                // ── Avatar picker ─────────────────────────────────────────
                Center(
                  child: AvatarPicker(
                    image: state.profileImage,
                    onTap: _onPickImage,
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // ── Full Name ─────────────────────────────────────────────
                RenttifyTextField(
                  label: 'Full Name*', // Updated from design
                  hint: 'Enter full name', // Made sense of design bug
                  controller: _nameController,
                  prefixIconAsset: AppIcons.userNameIcon,
                  keyboardType: TextInputType.name,
                  textInputAction: TextInputAction.next,
                  onChanged: (v) => ref
                      .read(createProfileNotifierProvider.notifier)
                      .onNameChanged(v),
                  validator: (v) {
                    if (v == null || v.trim().length < 2) {
                      return 'Please enter your full name';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: AppSpacing.md),

                // ── Mobile Number (read-only, pre-filled) ─────────────────
                RenttifyTextField(
                  label: 'Mobile Number',
                  hint: widget.isEditMode ? state.phoneNumber : '${widget.dialCode} ${widget.phone}',
                  prefixIconAsset: AppIcons.phoneIcon,
                  readOnly: true,
                  focusNode: _phoneFocusNode,
                ),

                const SizedBox(height: AppSpacing.md),

                // ── Email ─────────────────────────────────────────────────
                RenttifyTextField(
                  label: 'Email Address',
                  hint: TextConstants.createProfileEmailHint,
                  controller: _emailController,
                  prefixIconAsset: AppIcons.emailIcon,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: widget.isEditMode ? TextInputAction.next : TextInputAction.done,
                  onChanged: (v) => ref
                      .read(createProfileNotifierProvider.notifier)
                      .onEmailChanged(v),
                ),

                if (widget.isEditMode) ...[
                  const SizedBox(height: AppSpacing.md),
                  // ── Location ──────────────────────────────────────────────
                  _buildLocationDropdown(),
                ],

                // Extra bottom padding so the last field isn't hidden by the
                // pinned bottom bar when the keyboard is open.
                const SizedBox(height: AppSpacing.xxl),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLocationDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Location',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimaryLight,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: _selectedLocation,
              hint: const Text(
                'Select a location',
                style: TextStyle(
                  color: Color(0xFF9CA3AF),
                  fontSize: 15,
                ),
              ),
              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Color(0xFF9CA3AF)),
              items: ['Navalur, Chennai', 'Bangalore', 'Hyderabad'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 15,
                      color: AppColors.textPrimaryLight,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedLocation = newValue;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  // ── Handlers ────────────────────────────────────────────────────────────────

  Future<void> _onPickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 800,
    );
    if (picked != null && mounted) {
      ref
          .read(createProfileNotifierProvider.notifier)
          .onImagePicked(File(picked.path));
    }
  }

  void _onCreateProfile() {
    if (_formKey.currentState?.validate() ?? false) {
      ref.read(createProfileNotifierProvider.notifier).createProfile();
    }
  }
}
