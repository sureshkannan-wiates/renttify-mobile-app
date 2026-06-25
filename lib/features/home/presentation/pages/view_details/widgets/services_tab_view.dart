import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/constants/app_fonts.dart';
import '../../../../data/model/provider_detail.dart';

/// Tab view showing list of services and why choose badges.
class ServicesTabView extends StatelessWidget {
  final ValueChanged<String> onServiceTap;
  final List<ServiceInfo> services;

  const ServicesTabView({
    super.key,
    required this.onServiceTap,
    required this.services,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.md, AppSpacing.md, AppSpacing.md, 100),
      children: [
        const SizedBox(height: 8),
        Text(
          'Services Offered',
          style: TextStyle(
            fontFamily: AppFonts.satoshi,
            fontSize: 17,
            fontVariations: const [FontVariation('wght', 600)],
            color: AppColors.aboutTitle.withValues(alpha: 0.5),
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 12),
        ...services.map((s) => Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              padding: const EdgeInsets.all(AppSpacing.xs)
                  .copyWith(left: AppSpacing.sm, right: AppSpacing.sm),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(color: AppColors.borderLight, width: 1.2),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      AppImages.popularcategories,
                      width: 44,
                      height: 44,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                s.title,
                                style: const TextStyle(
                                  fontFamily: AppFonts.satoshi,
                                  fontSize: 14.5,
                                  fontVariations: [FontVariation('wght', 700)],
                                  color: AppColors.textSecondaryLight,
                                  letterSpacing: -0.8,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                s.desc,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: AppFonts.satoshi,
                                  fontSize: 12,
                                  fontVariations: [FontVariation('wght', 500)],
                                  color: AppColors.inActiveCategory,
                                  letterSpacing: -0.8,
                                  height: 1.2,
                                ),
                              ),
                              const SizedBox(height: 4),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'Starting from ',
                              style: TextStyle(
                                fontFamily: AppFonts.satoshi,
                                fontSize: 12,
                                fontVariations: const [FontVariation('wght', 500)],
                                color: AppColors.aboutTitle.withValues(alpha: 0.5),
                                letterSpacing: -0.8,
                              ),
                            ),
                            Text(
                              s.price,
                              style: const TextStyle(
                                fontFamily: AppFonts.satoshi,
                                fontSize: 14,
                                fontVariations: [FontVariation('wght', 700)],
                                color: AppColors.textSecondaryLight,
                                letterSpacing: -0.8,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 4),
                  GestureDetector(
                    onTap: () => onServiceTap(s.title),
                    child: const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.textSecondaryLight,
                      size: 20,
                    ),
                  ),
                ],
              ),
            )),
        const SizedBox(height: AppSpacing.md),
        Text(
          'Why Choose Us',
          style: TextStyle(
            fontFamily: AppFonts.satoshi,
            fontSize: 16,
            fontVariations: const [FontVariation('wght', 500)],
            color: AppColors.aboutTitle.withValues(alpha: 0.5),
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildWhyBadge(
              AppIcons.viewDetailsVerifiedProfile,
              'Verified Provider',
              AppColors.renttifyBlue.withValues(alpha: 0.05),
            ),
            _buildWhyBadge(
              AppIcons.viewDetailsBackgroundChecked,
              'Background Checked',
              AppColors.bgChecked.withValues(alpha: 0.05),
            ),
            _buildWhyBadge(
              AppIcons.viewDetailsTrainedProfessional,
              'Trained Professional',
              AppColors.bgProfessional,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWhyBadge(String iconPath, String label, Color color) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
            child: Center(
              child: SvgPicture.asset(
                iconPath,
                width: 20,
                height: 20,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppFonts.satoshi,
              fontSize: 14,
              fontVariations: [FontVariation('wght', 700)],
              color: AppColors.textSecondaryLight,
              letterSpacing: -0.8,
            ),
          ),
        ],
      ),
    );
  }
}
