import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_icons.dart';
import '../../core/theme/app_theme.dart';

/// A premium horizontal card widget used for both Rentals and Assistance listings on the View All screen.
class RenttifyHorizontalCard extends StatelessWidget {
  const RenttifyHorizontalCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.views,
    required this.saves,
    required this.contacts,
    required this.onViewDetailsTap,
    required this.onCallNowTap,
    this.rating = '4.8 (100+)',
    this.price,
    this.location,
    this.tags,
    this.isFeatured = false,
    this.isVerified = false,
    this.isFavorite = false,
    this.onFavoriteTap,
  });

  final String imagePath;
  final String title;
  final String views;
  final String saves;
  final String contacts;
  final VoidCallback onViewDetailsTap;
  final VoidCallback onCallNowTap;
  final String rating;
  final String? price;
  final String? location;
  final List<String>? tags;
  final bool isFeatured;
  final bool isVerified;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      padding:
          const EdgeInsets.all(AppSpacing.xxs).copyWith(right: AppSpacing.xs),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(
          color: AppColors.borderLight,
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Left: Image and Rating Overlay ─────────────────────────────────
          Stack(
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.xs),
                child: Image.asset(
                  imagePath,
                  width: 135,
                  height: 155,
                  fit: BoxFit.cover,
                ),
              ),
              // Corrected Rating Badge: Positioned over the bottom of the image with precise width matching the UI
              Positioned(
                bottom: 2, // Sits cleanly inside the image frame at the bottom
                left: 2, // Creates an even margin on the left
                right: 2, // Extends across the width to match the image display
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.ratingBg, // Light peach background
                    border: Border.all(
                      color: AppColors.ratingBorder, // Warm peach border accent
                      width: 1.2,
                    ),
                    borderRadius:
                        BorderRadius.circular(AppRadius.sm), // Pill shape
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment
                        .center, // Centers the content inside the wide bar
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      const Icon(
                        Icons.star,
                        size: 10,
                        color: AppColors.ratingBorder, // Dark orange/amber star
                      ),
                      const SizedBox(width: 3),
                      Text(
                        rating,
                        style: const TextStyle(
                          fontFamily: 'Satoshi',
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

          // ── Right: Details, Stats, and Action Buttons ──────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Line 1: Title, Verified, Featured & Heart Icon
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Satoshi',
                                fontSize: 15,
                                fontVariations: [FontVariation('wght', 700)],
                                color: AppColors.textSecondaryLight,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ),
                          if (isVerified) ...[
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.verified,
                              size: 13,
                              color: Color(0xFF0EA5E9),
                            ),
                          ],
                          if (isFeatured) ...[
                            const SizedBox(width: 30),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFF7A00),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'FEATURED',
                                style: TextStyle(
                                  fontFamily: 'Satoshi',
                                  fontSize: 8,
                                  fontVariations: [FontVariation('wght', 800)],
                                  color: Colors.white,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: 4),
                    // Favorite Heart Button
                    GestureDetector(
                      onTap: onFavoriteTap,
                      child: Container(
                        padding: EdgeInsets.all(4),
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
                            colorFilter: ColorFilter.mode(
                              isFavorite
                                  ? Colors.red
                                  : AppColors.textSecondaryLight,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                if (price == null && location != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    location!,
                    style: const TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 11,
                      fontVariations: [FontVariation('wght', 500)],
                      color: AppColors.textQuaternaryLight,
                      height: 1.0,
                      letterSpacing: -0.3,
                    ),
                  ),
                ],

                const SizedBox(height: 5),

                // Line 2: Rentals (Price) or Assistance (Location)
                if (price != null) ...[
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppIcons.wallet,
                        width: 12,
                        height: 12,
                      ),
                      const SizedBox(width: 4),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: price!,
                              style: const TextStyle(
                                fontFamily: 'Satoshi',
                                fontSize: 12,
                                fontVariations: [FontVariation('wght', 500)],
                                color: AppColors.textSecondaryLight,
                              ),
                            ),
                            const TextSpan(
                              text: ' /month',
                              style: TextStyle(
                                fontFamily: 'Satoshi',
                                fontSize: 12,
                                fontVariations: [FontVariation('wght', 500)],
                                color: AppColors.textQuinaryLight,
                                letterSpacing: -0.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                ],

                // Line 3: Rentals (Location) or Assistance (Tags)
                if (price != null && location != null) ...[
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppIcons.homeLocationPin,
                        width: 12,
                        height: 12,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          location!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontFamily: 'Satoshi',
                              fontSize: 12,
                              fontVariations: [FontVariation('wght', 600)],
                              color: AppColors.textSecondaryLight,
                              letterSpacing: -0.8),
                        ),
                      ),
                    ],
                  ),
                ] else if (tags != null) ...[
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const NeverScrollableScrollPhysics(),
                    child: Row(
                      children: tags!.map((tag) => _buildTagChip(tag)).toList(),
                    ),
                  ),
                ],

                // Line 4: Stats Row (Views, Saves, Contacts)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFFF1F1F1), width: 1.0),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildStatColumn(
                        iconPath: AppIcons.viewEyeIcon,
                        value: views,
                        label: 'Views',
                      ),
                      _buildStatColumn(
                        iconPath: AppIcons.heart,
                        value: saves,
                        label: 'Saves',
                      ),
                      _buildStatColumn(
                        iconPath: AppIcons.viewAllCall,
                        value: contacts,
                        label: 'Contacts',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // Line 5: Action Buttons Row
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: onViewDetailsTap,
                        child: Container(
                          height: 30,
                          decoration: BoxDecoration(
                            color: AppColors.renttifyBlue,
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'View Details',
                            style: TextStyle(
                              fontFamily: 'Satoshi',
                              fontSize: 11,
                              fontVariations: [FontVariation('wght', 700)],
                              color: Colors.white,
                              letterSpacing: -0.8,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: onCallNowTap,
                        child: Container(
                          height: 30,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF4EB),
                            border: Border.all(
                              color: const Color(0xFFFFE0CC),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Call Now',
                            style: TextStyle(
                              fontFamily: 'Satoshi',
                              fontSize: 11,
                              fontVariations: [FontVariation('wght', 700)],
                              color: Color(0xFFFF7A00),
                              letterSpacing: -0.8,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTagChip(String text) {
    return Container(
      margin: const EdgeInsets.symmetric(
        vertical: 5,
      ).copyWith(right: 5),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.tagBg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Satoshi',
          fontSize: 9,
          fontVariations: [FontVariation('wght', 600)],
          color: AppColors.textSecondaryLight,
          height: 1.0,
          letterSpacing: -0.3,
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
            width: 10,
            height: 10,
          ),
          const SizedBox(width: 4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontFamily: 'Satoshi',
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
                  fontFamily: 'Satoshi',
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

  Widget _buildStatDivider() {
    return Container(
      width: 1.0,
      height: 18,
      color: const Color(0xFFEBEBEB),
    );
  }
}
