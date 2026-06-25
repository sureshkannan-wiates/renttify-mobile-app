import 'package:flutter/material.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../data/model/provider_detail.dart';

/// Card item representing a duration type and amount with edit/delete actions.
class PricingItemCard extends StatelessWidget {
  final RentalPriceInfo priceInfo;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const PricingItemCard({
    super.key,
    required this.priceInfo,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderLight, width: 1.2),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Type',
                style: TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 15,
                  fontVariations: const [FontVariation('wght', 500)],
                  color: AppColors.subtext,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                priceInfo.duration,
                style: const TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 17,
                  fontVariations: [FontVariation('wght', 600)],
                  color: AppColors.textSecondaryLight,
                  letterSpacing: -0.8,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Amount',
                style: TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 14,
                  fontVariations: const [FontVariation('wght', 500)],
                  color: AppColors.textSecondaryLight.withValues(alpha: 0.4),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                priceInfo.price,
                style: const TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 16,
                  fontVariations: [FontVariation('wght', 700)],
                  color: AppColors.textSecondaryLight,
                ),
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                color: AppColors.textSecondaryLight.withValues(alpha: 0.8),
                onPressed: onEdit,
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline_rounded),
                color: AppColors.error,
                onPressed: onDelete,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
