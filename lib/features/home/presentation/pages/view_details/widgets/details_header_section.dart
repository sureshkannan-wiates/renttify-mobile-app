import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/app_fonts.dart';
import 'detail_stat_column.dart';
import 'detail_tag_chip.dart';

/// The details header section shown inside the SliverToBoxAdapter.
class DetailsHeaderSection extends StatelessWidget {
  final String providerName;
  final String subtitle;
  final String rating;
  final String location;
  final List<String> tags;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final bool isRentals;
  final String views;
  final String saves;
  final String contacts;
  final String experience;
  final String description;
  final String serviceAreas;

  const DetailsHeaderSection({
    super.key,
    required this.providerName,
    required this.subtitle,
    required this.rating,
    required this.location,
    required this.tags,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.isRentals,
    required this.views,
    required this.saves,
    required this.contacts,
    required this.experience,
    required this.description,
    required this.serviceAreas,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        providerName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: AppFonts.satoshi,
                          fontSize: 23,
                          fontVariations: [FontVariation('wght', 800)],
                          color: AppColors.textSecondaryLight,
                          letterSpacing: -1,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.verified,
                      size: 18,
                      color: Color(0xFF0EA5E9),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.callBg,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: Colors.black.withValues(alpha: 0.1),
                  ),
                ),
                child: const Text(
                  'FEATURED',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 12,
                    fontVariations: [FontVariation('wght', 700)],
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: onFavoriteTap,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(
                      color: AppColors.borderLight,
                    ),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      AppIcons.heart,
                      width: 14,
                      height: 14,
                      colorFilter: ColorFilter.mode(
                        isFavorite ? Colors.red : AppColors.textSecondaryLight,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Text(
            subtitle,
            style: const TextStyle(
              fontFamily: AppFonts.satoshi,
              fontSize: 16,
              fontVariations: [FontVariation('wght', 500)],
              color: AppColors.textSecondaryLight,
              letterSpacing: -0.8,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              SvgPicture.asset(
                AppIcons.viewAllStar,
                width: 12,
                height: 12,
                colorFilter: const ColorFilter.mode(
                  AppColors.ratingBorder,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                rating,
                style: const TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 14,
                  fontVariations: [FontVariation('wght', 600)],
                  color: AppColors.ratingBorder,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(width: 12),
              SvgPicture.asset(
                AppIcons.homeLocationPin,
                width: 12,
                height: 12,
              ),
              const SizedBox(width: 4),
              Text(
                location,
                style: const TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 14,
                  fontVariations: [FontVariation('wght', 600)],
                  color: AppColors.textSecondaryLight,
                  letterSpacing: -0.8,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: tags.map((t) => DetailTagChip(text: t)).toList(),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                DetailStatColumn(value: views, label: 'Views'),
                DetailStatColumn(value: saves, label: 'Saves'),
                DetailStatColumn(value: contacts, label: 'Contacts'),
                DetailStatColumn(value: experience, label: 'Experience'),
              ],
            ),
          ),
          if (isRentals) ...[
            const SizedBox(height: AppSpacing.md),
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
          ],
        ],
      ),
    );
  }
}
