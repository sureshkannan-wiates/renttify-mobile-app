import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/theme/app_theme.dart';

class ServiceDetailsSheet extends StatelessWidget {
  const ServiceDetailsSheet({
    super.key,
    required this.serviceName,
  });

  final String serviceName;

  @override
  Widget build(BuildContext context) {
    // Determine details and variants based on the service clicked
    final String imagePath = AppImages.popularcategories;
    final String description =
        "This service is ideal for maintaining a clean and hygienic home on a daily or regular basis. I will clean all rooms, hall, and kitchen as per your requirements using safe and effective cleaning products. You can choose the plan that works best for you daily, monthly or quarterly.";

    final List<Map<String, String>> variants = [
      {
        'title': 'Daily Plan',
        'subtitle': 'General cleaning of rooms, hall, kitchen and floors.',
        'price': '₹699 / day',
      },
      {
        'title': 'Bathroom Deep Cleaning',
        'subtitle':
            'Deep cleaning and sanitization of bathrooms and wash areas.',
        'price': '₹799 / month',
      },
      {
        'title': 'Cooking Assistance',
        'subtitle':
            'Cooking delicious and healthy meals as per your requirements.',
        'price': '₹850 / 3 Months',
      },
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppRadius.sm),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Drag Handle ───────────────────────────────────────────────────
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFE2E2E2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // ── Header (Category Image & Title) ────────────────────────────────
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  imagePath,
                  width: 44,
                  height: 44,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                serviceName,
                style: const TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 23,
                  fontVariations: [FontVariation('wght', 800)],
                  color: AppColors.textSecondaryLight,
                  letterSpacing: -1,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.md),

          // ── Description Paragraph ─────────────────────────────────────────
          Text(
            description,
            style: const TextStyle(
              fontFamily: 'Satoshi',
              fontSize: 16,
              fontVariations: [FontVariation('wght', 500)],
              color: AppColors.textQuaternaryLight,
              height: 1.4,
              letterSpacing: -0.8,
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          // ── Available Price Variants Label ────────────────────────────────
          Text(
            'Available Price Variants',
            style: TextStyle(
              fontFamily: 'Satoshi',
              fontSize: 16,
              fontVariations: [FontVariation('wght', 500)],
              color: AppColors.aboutTitle.withValues(alpha: 0.5),
              letterSpacing: -0.5,
            ),
          ),

          const SizedBox(height: AppSpacing.xs),

          // ── Price Variants Cards ──────────────────────────────────────────
          Column(
            children: variants.map((v) => _buildVariantCard(v)).toList(),
          ),

          const SizedBox(height: AppSpacing.md),

          // ── Sticky Action Buttons ─────────────────────────────────────────
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    // Call trigger
                  },
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF7A00),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AppIcons.call,
                          width: 14,
                          height: 14,
                          colorFilter: const ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Call Now',
                          style: TextStyle(
                            fontFamily: 'Satoshi',
                            fontSize: 14,
                            fontVariations: [FontVariation('wght', 800)],
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              // Chat Button
              GestureDetector(
                onTap: () {
                  // Open Chat
                },
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF), // light blue
                    border: Border.all(
                      color: const Color(0xFFBFDBFE), // light blue border
                      width: 1.2,
                    ),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      AppIcons.viewDetailsChat,
                      width: 18,
                      height: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24), // spacing at bottom
        ],
      ),
    );
  }

  Widget _buildVariantCard(Map<String, String> variant) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: AppColors.borderLight,
          width: 1.2,
        ),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  variant['title']!,
                  style: const TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 14,
                    fontVariations: [FontVariation('wght', 700)],
                    color: AppColors.textSecondaryLight,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  variant['subtitle']!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Satoshi',
                    fontSize: 12,
                    fontVariations: [FontVariation('wght', 500)],
                    color: AppColors.inActiveCategory,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            variant['price']!,
            style: const TextStyle(
              fontFamily: 'Satoshi',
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
