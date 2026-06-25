import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/router/app_router.dart';
import 'package:go_router/go_router.dart';
import '../../../../../create_profile/application/create_profile_state.dart';

/// My Profile section displaying user information.
class MyProfileSection extends ConsumerWidget {
  const MyProfileSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(createProfileNotifierProvider);
    final String displayName = profileState.fullName.trim().isNotEmpty
        ? profileState.fullName
        : 'Saad123'; // As per the design

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'My Profile',
          style: TextStyle(
            fontFamily: AppFonts.satoshi,
            fontSize: 17,
            fontVariations: [FontVariation('wght', 800)],
            color: AppColors.textSecondaryLight,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppRadius.lg,
            vertical: AppSpacing.md + AppSpacing.xxs,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.borderLight, width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.02),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              // Circular Avatar with Orange border
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFFF7A00), // orange border
                    width: 2.5,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: ClipOval(
                    child: profileState.profileImage != null
                        ? Image.file(
                            profileState.profileImage!,
                            fit: BoxFit.cover,
                          )
                        : Image.asset(
                            AppImages.profilePlaceholder,
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),

              // User Text Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      displayName,
                      style: const TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 20,
                        fontVariations: [FontVariation('wght', 800)],
                        color: AppColors.textPrimaryLight,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'view and edit profile',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 14,
                        fontVariations: const [FontVariation('wght', 500)],
                        color:
                            AppColors.textSecondaryLight.withValues(alpha: 0.6),
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),

              // Edit Profile button
              GestureDetector(
                onTap: () => context.pushNamed(AppRoutes.editProfile),
                behavior: HitTestBehavior.opaque,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border:
                        Border.all(color: const Color(0xFFF1F1F1), width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      AppIcons.editPenIcon, // Assuming this is an edit icon
                      width: 16,
                      height: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
