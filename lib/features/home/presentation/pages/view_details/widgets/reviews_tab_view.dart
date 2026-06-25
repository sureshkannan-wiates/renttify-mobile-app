import 'package:flutter/material.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/constants/app_fonts.dart';
import '../../../../data/model/provider_detail.dart';

/// Tab view showing customer review cards.
class ReviewsTabView extends StatelessWidget {
  final List<ReviewInfo> reviews;

  const ReviewsTabView({
    super.key,
    required this.reviews,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.md, AppSpacing.md, AppSpacing.md, 100),
      children: [
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Customer Reviews',
              style: TextStyle(
                fontFamily: AppFonts.satoshi,
                fontSize: 17,
                fontVariations: const [FontVariation('wght', 600)],
                color: AppColors.aboutTitle.withValues(alpha: 0.5),
                letterSpacing: -0.8,
              ),
            ),
            Row(
              children: [
                Text(
                  'Sort by: ',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 13,
                    fontVariations: const [FontVariation('wght', 400)],
                    color: Colors.black.withValues(alpha: 0.6),
                    letterSpacing: -0.5,
                  ),
                ),
                const Text(
                  'Most Popular',
                  style: TextStyle(
                    fontFamily: AppFonts.satoshi,
                    fontSize: 13,
                    fontVariations: [FontVariation('wght', 700)],
                    color: Colors.black,
                    letterSpacing: -0.5,
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down,
                  size: 14,
                  color: AppColors.textSecondaryLight,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        if (reviews.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Center(
              child: Text(
                'No reviews yet.',
                style: TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 15,
                  fontVariations: const [FontVariation('wght', 500)],
                  color: AppColors.aboutTitle.withValues(alpha: 0.5),
                  letterSpacing: -0.5,
                ),
              ),
            ),
          )
        else
          ...reviews.map((r) => Container(
                margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: AppColors.borderLight, width: 1.2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              r.name,
                              style: const TextStyle(
                                fontFamily: AppFonts.satoshi,
                                fontSize: 14,
                                fontVariations: [FontVariation('wght', 700)],
                                color: AppColors.textSecondaryLight,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              "${r.date}  •  ${r.location}",
                              style: const TextStyle(
                                fontFamily: AppFonts.satoshi,
                                fontSize: 12,
                                fontVariations: [FontVariation('wght', 500)],
                                color: AppColors.inActiveCategory,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: List.generate(
                            r.rating,
                            (index) => const Icon(
                              Icons.star_rounded,
                              color: AppColors.reviewStarColor,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      r.comment,
                      style: const TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 15,
                        fontVariations: [FontVariation('wght', 500)],
                        color: AppColors.reviewTextColor,
                        height: 1.4,
                        letterSpacing: -0.8,
                      ),
                    ),
                  ],
                ),
              )),
      ],
    );
  }
}
