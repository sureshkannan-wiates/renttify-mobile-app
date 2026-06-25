import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../application/card_listing_state.dart';
import '../../../../data/model/card_listing.dart';
import 'manage_listing_card.dart';

/// Section showing the user's active listings ("My Listings") with a view all link
/// and a horizontal layout containing active cards with Manage actions.
class MyListingsSection extends ConsumerWidget {
  const MyListingsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listingsAsync = ref.watch(cardListingStateProvider);
    final listings = listingsAsync.value ?? [];

    // Retrieve Lakshmi R (Assistance listing)
    final lakshmi = listings.firstWhere(
      (e) => e.id == 'home_assistance_lakshmi',
      orElse: () => const CardListing(
        id: 'home_assistance_lakshmi',
        title: 'Lakshmi R',
        imagePath: AppImages.trendingServices,
        views: '2.0k',
        saves: '1.5k',
        contacts: '10',
        rating: '4.8 (80+)',
        isFeatured: true,
        isVerified: true,
        type: 'assistance',
        categories: [],
        tags: ['Home Cleaning', 'Bathroom Cleaning', '+2 More'],
      ),
    );

    // Retrieve Modern Sofa for Rent (Rental listing)
    final sofa = listings.firstWhere(
      (e) => e.id == 'home_rental_sofa',
      orElse: () => const CardListing(
        id: 'home_rental_sofa',
        title: 'Modern Sofa for Rent',
        imagePath: AppImages.featuredRentals,
        views: '2.0k',
        saves: '1.0k',
        contacts: '10',
        rating: '4.8 (100+)',
        price: '₹2,599',
        location: 'Navalur, Chennai',
        isFeatured: true,
        isVerified: false,
        type: 'rentals',
        categories: [],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'My Listings',
              style: TextStyle(
                fontFamily: AppFonts.satoshi,
                fontSize: 17,
                fontVariations: [FontVariation('wght', 800)],
                color: AppColors.textSecondaryLight,
                letterSpacing: -0.8,
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: Text(
                'View All',
                style: TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 13,
                  fontVariations: [FontVariation('wght', 500)],
                  color: AppColors.textSecondaryLight.withValues(alpha: 0.7),
                  letterSpacing: -0.5,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        // Side-by-side Listing Cards
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ManageListingCard(
                imagePath: lakshmi.imagePath,
                title: lakshmi.title,
                views: lakshmi.views,
                saves: lakshmi.saves,
                rating: lakshmi.rating,
                tags: lakshmi.tags,
                isFeatured: lakshmi.isFeatured,
                isVerified: lakshmi.isVerified,
                onManageTap: () {},
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: ManageListingCard(
                imagePath: sofa.imagePath,
                title: sofa.title,
                views: sofa.views,
                saves: sofa.saves,
                price: sofa.price,
                location: sofa.location,
                isFeatured: sofa.isFeatured,
                isVerified: sofa.isVerified,
                onManageTap: () {},
              ),
            ),
          ],
        ),
      ],
    );
  }
}
