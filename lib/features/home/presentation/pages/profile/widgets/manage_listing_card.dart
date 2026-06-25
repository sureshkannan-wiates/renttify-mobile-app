import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../common/widgets/renttify_button.dart';

/// A custom card widget for the profile screen to manage active listings.
class ManageListingCard extends StatelessWidget {
  const ManageListingCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.views,
    required this.saves,
    required this.onManageTap,
    this.rating,
    this.price,
    this.location,
    this.tags,
    this.isFeatured = true,
    this.isVerified = false,
    this.width,
  });

  final String imagePath;
  final String title;
  final String views;
  final String saves;
  final VoidCallback onManageTap;
  final String? rating;
  final String? price;
  final String? location;
  final List<String>? tags;
  final bool isFeatured;
  final bool isVerified;
  final double? width;

  bool get isAssistance => tags != null;

  @override
  Widget build(BuildContext context) {
    final cardContent = Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: AppColors.borderLight,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Image + Badges Section
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppRadius.lg - 1),
                  topRight: Radius.circular(AppRadius.lg - 1),
                ),
                child: Image.asset(
                  imagePath,
                  width: double.infinity,
                  height: 125,
                  fit: BoxFit.cover,
                ),
              ),

              // Featured banner
              if (isFeatured)
                Positioned(
                  top: AppSpacing.xs + 2,
                  right: AppSpacing.xs + 2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.callBg,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: Colors.black.withValues(alpha: 0.1),
                        width: 1,
                      ),
                    ),
                    child: const Text(
                      'FEATURED',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 7,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                ),

              // Views and Saves stats cutout
              Positioned(
                bottom: -1.5,
                left: 0,
                child: ClipPath(
                  clipper: const _ManageCardClipper(radius: 32),
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.only(
                      left: 6,
                      top: 6,
                      right: 35,
                      bottom: 6,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2.5),
                          decoration: BoxDecoration(
                            color: AppColors.viewBgColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(color: AppColors.viewBgColor.withValues(alpha: 0.1)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                AppIcons.viewEyeIcon,
                                width: 9,
                                height: 9,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                '$views Views',
                                style: const TextStyle(
                                  fontFamily: AppFonts.satoshi,
                                  fontSize: 7,
                                  fontVariations: [FontVariation('wght', 700)],
                                  letterSpacing: -0.5,
                                  color: AppColors.viewBgColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2.5),
                          decoration: BoxDecoration(
                            color: AppColors.savesChipBgColor.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(color: AppColors.savesChipBgColor.withValues(alpha: 0.1)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.favorite,
                                size: 9,
                                color: AppColors.savesChipBgColor,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                '$saves Saves',
                                style: TextStyle(
                                  fontFamily: AppFonts.satoshi,
                                  fontSize: 7,
                                  fontVariations: const [FontVariation('wght', 700)],
                                  color: Colors.red.shade400,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Details Section
          Padding(
            padding: const EdgeInsets.all(AppSpacing.xs + 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title and Rating/Price row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: AppFonts.satoshi,
                                fontSize: 13,
                                fontVariations: [FontVariation('wght', 800)],
                                color: AppColors.textSecondaryLight,
                                letterSpacing: -0.8,
                              ),
                            ),
                          ),
                          const SizedBox(width: 2),
                          if (isVerified)
                            const Icon(
                              Icons.verified,
                              size: 13,
                              color: Colors.blue,
                            ),
                        ],
                      ),
                    ),
                    if (rating != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.ratingBg.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                            color: AppColors.ratingBg.withValues(alpha: 0.1),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 10,
                              color: AppColors.ratingBg,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              rating!,
                              style: const TextStyle(
                                fontFamily: AppFonts.satoshi,
                                fontSize: 7,
                                fontWeight: FontWeight.w700,
                                color: AppColors.ratingBg,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),

                if (isAssistance)
                  const Divider(
                    color: AppColors.borderLight,
                  ),

                // Price display for rentals
                if (price != null) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppIcons.wallet,
                        width: 12,
                        height: 12,
                      ),
                      const SizedBox(width: 4),
                      Row(
                        children: [
                          Text(
                            price!,
                            style: const TextStyle(
                              fontFamily: AppFonts.satoshi,
                              fontSize: 10,
                              fontVariations: [FontVariation('wght', 700)],
                              color: AppColors.textSecondaryLight,
                              letterSpacing: -0.8,
                            ),
                          ),
                          const Text(
                            '/month',
                            style: TextStyle(
                              fontFamily: AppFonts.satoshi,
                              fontSize: 10,
                              fontVariations: [FontVariation('wght', 700)],
                              color: AppColors.textQuinaryLight,
                              letterSpacing: -0.8,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],

                const SizedBox(height: 4),

                // Chips (Services) or Location (Rentals)
                if (tags != null)
                  Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: tags!.map((t) => _buildMiniChip(t)).toList(),
                  )
                else if (location != null)
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 11,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          location!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: AppFonts.satoshi,
                            fontSize: 10,
                            fontVariations: [FontVariation('wght', 500)],
                            color: AppColors.textSecondaryLight,
                            letterSpacing: -0.8,
                          ),
                        ),
                      ),
                    ],
                  ),

                const SizedBox(height: AppSpacing.sm),

                // Full-width Outlined Manage Button
                RenttifyButton(
                  label: 'Manage',
                  onTap: onManageTap,
                  height: 32,
                  fontSize: 11,
                  showArrow: false,
                  isOutlined: true,
                  borderColor: AppColors.renttifyBlue,
                  textColor: AppColors.renttifyBlue,
                  borderRadius: AppRadius.sm - 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );

    if (width != null) {
      return SizedBox(
        width: width,
        child: cardContent,
      );
    }

    return cardContent;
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
          fontSize: 8,
          fontVariations: [FontVariation('wght', 500)],
          color: AppColors.textSecondaryLight,
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}

class _ManageCardClipper extends CustomClipper<Path> {
  final double radius;

  const _ManageCardClipper({this.radius = 32.0});

  @override
  Path getClip(Size size) {
    final path = Path();
    final w = size.width;
    final h = size.height;
    final r = radius;
    const double tan75 = 3.73205;

    final double x0 = w - r - (h / tan75);

    path.moveTo(0, h);
    path.lineTo(0, 0);
    path.lineTo(x0, 0);

    path.cubicTo(x0 + r, 0, w - r, h, w, h);

    path.lineTo(0, h);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
