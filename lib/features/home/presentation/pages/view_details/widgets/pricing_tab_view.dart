import 'package:flutter/material.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/constants/app_fonts.dart';

import '../../../../data/model/provider_detail.dart';

/// Tab view showing available pricing variants for rentals.
class PricingTabView extends StatelessWidget {
  final List<RentalPriceInfo> rentalPrices;

  const PricingTabView({
    super.key,
    required this.rentalPrices,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.md, AppSpacing.md, AppSpacing.md, 100),
      children: [
        const SizedBox(height: 12),
        Text(
          'Available Price Variants',
          style: TextStyle(
            fontFamily: AppFonts.satoshi,
            fontSize: 17,
            fontVariations: const [FontVariation('wght', 600)],
            color: AppColors.aboutTitle.withValues(alpha: 0.5),
            letterSpacing: -0.8,
          ),
        ),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: AppSpacing.md,
          mainAxisSpacing: AppSpacing.md,
          childAspectRatio: 3.0,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          children: rentalPrices
              .map((item) => _PricingCard(price: item.price, duration: item.duration))
              .toList(),
        ),
      ],
    );
  }
}

class _PricingCard extends StatelessWidget {
  final String price;
  final String duration;

  const _PricingCard({
    required this.price,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: AppColors.borderLight,
          width: 1.2,
        ),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Center(
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: price,
                style: const TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 15,
                  fontVariations: [FontVariation('wght', 800)],
                  color: AppColors.textSecondaryLight,
                  letterSpacing: -0.8,
                ),
              ),
              TextSpan(
                text: ' / $duration',
                style: const TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 15,
                  fontVariations: [FontVariation('wght', 800)],
                  color: AppColors.textSecondaryLight,
                  letterSpacing: -0.8,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
