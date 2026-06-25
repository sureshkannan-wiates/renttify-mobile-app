import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../create_profile/application/create_profile_state.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/router/app_router.dart';

class HomeHeader extends ConsumerWidget {
  const HomeHeader({super.key});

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
                style: AppTextTheme.satoshiHeaderGreetingHome(
                  color: AppColors.textSecondaryLight,
                ),
              ),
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
                    style: AppTextTheme.satoshiLocation(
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
              GestureDetector(
                onTap: () => context.pushNamed(AppRoutes.profile),
                child: Container(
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
              ),
            ],
          ),
        ],
      ),
    );
  }
}
