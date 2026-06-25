import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../create_profile/application/create_profile_state.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_theme.dart';

class ExploreHeader extends ConsumerWidget {
  const ExploreHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(createProfileNotifierProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good Evening',
                style: AppTextTheme.satoshiHeaderGreeting(
                  color: AppColors.textSecondaryLight,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  SvgPicture.asset(
                    AppIcons.homeLocationPin,
                    width: 14,
                    height: 14,
                  ),
                  const SizedBox(width: AppSpacing.xxs),
                  Text(
                    'Tambaram, Chennai',
                    style: AppTextTheme.satoshiLocationSmall(
                      color: AppColors.textSecondaryLight,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xxs),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    size: 16,
                    color: AppColors.textSecondaryLight,
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              // Profile Avatar
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: profileState.profileImage != null
                      ? Image.file(
                          profileState.profileImage!,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          color: AppColors.profileImageBg,
                          padding: const EdgeInsets.all(AppSpacing.xs),
                          child: SvgPicture.asset(
                            AppIcons.profileIcon,
                            colorFilter: const ColorFilter.mode(
                              AppColors.renttifyBlue,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
