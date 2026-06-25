import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/theme/app_theme.dart';

/// Circular avatar picker widget with badge button.
class AvatarPicker extends StatelessWidget {
  const AvatarPicker({
    super.key,
    required this.image,
    required this.onTap,
  });

  final File? image;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasImage = image != null;

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // ── Avatar circle ─────────────────────────────────────────────────
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.profileImageBg,
              border: Border.all(
                color: hasImage ? AppColors.borderLight : Colors.transparent,
                width: 2,
              ),
            ),
            child: hasImage
                ? ClipOval(
                    child: Image.file(
                      image!,
                      fit: BoxFit.cover,
                      width: 96,
                      height: 96,
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: SvgPicture.asset(
                      AppIcons.profileIcon,
                      colorFilter: const ColorFilter.mode(
                        AppColors.renttifyBlue,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
          ),

          // ── Badge button (+ or edit pen) ──────────────────────────────────
          Positioned(
            bottom: -5,
            right: -5,
            child: Container(
              padding: EdgeInsets.all(9),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: hasImage ? AppColors.renttifyBlue : Colors.white,
                border: Border.all(
                  color: AppColors.borderLight,
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Center(
                child: SvgPicture.asset(
                  hasImage ? AppIcons.editPenIcon : AppIcons.plusIcon,
                  width: 14,
                  height: 14,
                  colorFilter: ColorFilter.mode(
                    hasImage ? Colors.white : AppColors.renttifyBlue,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
