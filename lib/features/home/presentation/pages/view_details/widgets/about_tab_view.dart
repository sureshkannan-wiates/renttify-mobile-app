import 'package:flutter/material.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/constants/app_fonts.dart';
import '../../../../data/model/provider_detail.dart';

/// Tab view showing detailed specifications and shift details for assistance.
class AboutTabView extends StatelessWidget {
  final Map<String, String> about;
  final String description;
  final String serviceAreas;
  final List<ShiftInfo> shifts;

  const AboutTabView({
    super.key,
    required this.about,
    required this.description,
    required this.serviceAreas,
    required this.shifts,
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
        const SizedBox(height: 8),
        Text(
          description,
          style: const TextStyle(
            fontFamily: AppFonts.satoshi,
            fontSize: 16,
            fontVariations: [FontVariation('wght', 600)],
            color: AppColors.textSecondaryLight,
            letterSpacing: -0.3,
            height: 1.4,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Divider(color: AppColors.borderLight),
        ...about.entries.map((e) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    e.key,
                    style: TextStyle(
                      fontFamily: AppFonts.satoshi,
                      fontSize: 16,
                      fontVariations: const [FontVariation('wght', 600)],
                      color: AppColors.aboutTitle.withValues(alpha: 0.5),
                      letterSpacing: -0.8,
                    ),
                  ),
                  Text(
                    e.value,
                    style: const TextStyle(
                      fontFamily: AppFonts.satoshi,
                      fontSize: 16,
                      fontVariations: [FontVariation('wght', 600)],
                      color: AppColors.textSecondaryLight,
                      letterSpacing: -0.8,
                    ),
                  ),
                ],
              ),
            )),
        const SizedBox(height: AppSpacing.sm),
        const Divider(color: Color(0xFFF1F1F1)),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Service Areas',
          style: TextStyle(
            fontFamily: AppFonts.satoshi,
            fontSize: 17,
            fontVariations: const [FontVariation('wght', 600)],
            color: AppColors.aboutTitle.withValues(alpha: 0.5),
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          serviceAreas,
          style: const TextStyle(
            fontFamily: AppFonts.satoshi,
            fontSize: 16,
            fontVariations: [FontVariation('wght', 500)],
            color: AppColors.textSecondaryLight,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Divider(color: AppColors.borderLight),
        if (shifts.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Availability',
            style: TextStyle(
              fontFamily: AppFonts.satoshi,
              fontSize: 16,
              fontVariations: const [FontVariation('wght', 600)],
              color: AppColors.aboutTitle.withValues(alpha: 0.5),
              letterSpacing: -0.8,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          ...shifts.map((shift) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      shift.name,
                      style: const TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 16,
                        fontVariations: [FontVariation('wght', 600)],
                        color: AppColors.textSecondaryLight,
                        letterSpacing: -0.8,
                      ),
                    ),
                    Text(
                      shift.time,
                      style: const TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 16,
                        fontVariations: [FontVariation('wght', 600)],
                        color: AppColors.textSecondaryLight,
                        letterSpacing: -0.8,
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ],
    );
  }
}
