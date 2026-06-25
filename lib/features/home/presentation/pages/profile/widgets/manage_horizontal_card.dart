import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/theme/app_theme.dart';

/// A custom horizontal card for active listings (Rentals & Assistance), displaying
/// status badges, tags, ratings, and a custom full-width action button.
class ManageHorizontalCard extends StatelessWidget {
  const ManageHorizontalCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.status,
    required this.price,
    required this.location,
    required this.views,
    required this.saves,
    required this.contacts,
    required this.onManageTap,
    this.isFeatured = false,
    this.isVerified = false,
    this.rating = '4.8 (100+)',
    this.priceSuffixBadge = '+4',
    this.buttonText = 'Manage',
    this.tags,
  });

  final String imagePath;
  final String title;
  final String status; // 'LIVE' or 'REJECTED'
  final String price;
  final String location;
  final String views;
  final String saves;
  final String contacts;
  final VoidCallback onManageTap;
  final bool isFeatured;
  final bool isVerified;
  final String rating;
  final String priceSuffixBadge;
  final String buttonText;
  final List<String>? tags;

  @override
  Widget build(BuildContext context) {
    final bool isLive = status.toUpperCase() == 'LIVE';
    final Color statusColor =
        isLive ? const Color(0xFF067914) : const Color(0xFFDC2626);

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      padding:
          const EdgeInsets.all(AppSpacing.xs).copyWith(right: AppSpacing.xs),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(
          color: AppColors.borderLight,
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF3F3F3).withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Left: Image, Status Badge, and Rating Overlay ─────────────────
          Stack(
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.xs),
                child: Image.asset(
                  imagePath,
                  width: 135,
                  height: 165,
                  fit: BoxFit.cover,
                ),
              ),
              // Status Badge (LIVE / REJECTED)
              Positioned(
                top: 8,
                right: 5,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(38),
                  ),
                  child: Text(
                    status.toUpperCase(),
                    style: const TextStyle(
                      fontFamily: AppFonts.satoshi,
                      fontSize: 9,
                      fontVariations: [FontVariation('wght', 700)],
                      color: Colors.white,
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
              ),
              // Rating Badge
              Positioned(
                bottom: 2,
                left: 2,
                right: 2,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.ratingBg,
                    border: Border.all(
                      color: AppColors.ratingBorder,
                      width: 1.2,
                    ),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      const Icon(
                        Icons.star,
                        size: 10,
                        color: AppColors.ratingBorder,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        rating,
                        style: const TextStyle(
                          fontFamily: AppFonts.satoshi,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ratingBorder,
                          height: 1.0,
                          letterSpacing: -0.8,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: AppSpacing.sm + 2),

          // ── Right: Details, Stats, and Action Button ──────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Line 1: Title, Featured Badge & Heart Icon
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            flex: 6,
                            child: Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: AppFonts.satoshi,
                                fontSize: 15,
                                fontVariations: [FontVariation('wght', 800)],
                                color: AppColors.textSecondaryLight,
                                letterSpacing: -0.8,
                              ),
                            ),
                          ),
                          if (isVerified) ...[
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.verified,
                              size: 15,
                              color: AppColors.secondary,
                            ),
                          ],
                          if (isFeatured) ...[
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFF7A00),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'FEATURED',
                                style: TextStyle(
                                  fontFamily: AppFonts.satoshi,
                                  fontSize: 9,
                                  fontVariations: [FontVariation('wght', 800)],
                                  color: Colors.white,
                                  letterSpacing: -0.3,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: 4),
                    // Heart icon
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        border: Border.all(
                          color: AppColors.borderLight,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppIcons.heart,
                          width: 9,
                          height: 9,
                          colorFilter: const ColorFilter.mode(
                            AppColors.textSecondaryLight,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Line 2: Tags List (for services) or Price Row (for rentals)
                if (tags != null)
                  Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: tags!.map((t) => _buildMiniChip(t)).toList(),
                  )
                else
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppIcons.walletGray,
                        width: 12,
                        height: 12,
                      ),
                      const SizedBox(width: 4),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: price,
                              style: const TextStyle(
                                fontFamily: AppFonts.satoshi,
                                fontSize: 12,
                                fontVariations: [FontVariation('wght', 500)],
                                color: AppColors.textSecondaryLight,
                              ),
                            ),
                            const TextSpan(
                              text: ' /month',
                              style: TextStyle(
                                fontFamily: AppFonts.satoshi,
                                fontSize: 12,
                                fontVariations: [FontVariation('wght', 500)],
                                color: AppColors.textQuinaryLight,
                                letterSpacing: -0.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (priceSuffixBadge.isNotEmpty) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.borderLight,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            priceSuffixBadge,
                            style: TextStyle(
                              fontFamily: AppFonts.satoshi,
                              fontSize: 9,
                              fontVariations: const [
                                FontVariation('wght', 700)
                              ],
                              color: AppColors.textSecondaryLight,
                              height: 1.0,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),

                const SizedBox(height: 8),

                // Line 3: Location Row
                Row(
                  children: [
                    SvgPicture.asset(
                      AppIcons.locationGray,
                      width: 12,
                      height: 12,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: AppFonts.satoshi,
                          fontSize: 12,
                          fontVariations: [FontVariation('wght', 600)],
                          color: AppColors.textSecondaryLight,
                          letterSpacing: -0.8,
                        ),
                      ),
                    ),
                  ],
                ),

                // Line 4: Stats Row (Views, Saves, Contacts)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFFF1F1F1), width: 1.0),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildStatColumn(
                        iconPath: AppIcons.viewEyesGray,
                        value: views,
                        label: 'Views',
                      ),
                      _buildStatColumn(
                        iconPath: AppIcons.heartGray,
                        value: saves,
                        label: 'Saves',
                      ),
                      _buildStatColumn(
                        iconPath: AppIcons.callGray,
                        value: contacts,
                        label: 'Contacts',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Line 5: Full-width Outlined Manage/Manage Boost Button
                GestureDetector(
                  onTap: onManageTap,
                  child: Container(
                    height: 30,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.renttifyBlue.withValues(alpha: .03),
                      border: Border.all(
                        color: AppColors.renttifyBlue.withValues(alpha: 0.1),
                        width: 1.2,
                      ),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      buttonText,
                      style: const TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 13,
                        fontVariations: [FontVariation('wght', 700)],
                        color: AppColors.renttifyBlue,
                        letterSpacing: -0.8,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.tagBg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: AppFonts.satoshi,
          fontSize: 9,
          fontVariations: [FontVariation('wght', 500)],
          color: AppColors.textSecondaryLight,
          letterSpacing: -0.5,
        ),
      ),
    );
  }

  Widget _buildStatColumn({
    required String iconPath,
    required String value,
    required String label,
  }) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            iconPath,
            width: 14,
            height: 14,
          ),
          const SizedBox(width: 4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 13,
                  fontVariations: [FontVariation('wght', 800)],
                  color: AppColors.textSecondaryLight,
                  height: 1.0,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                label,
                style: const TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 11,
                  fontVariations: [FontVariation('wght', 600)],
                  color: AppColors.textQuinaryLight,
                  height: 1.0,
                  letterSpacing: -0.8,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
