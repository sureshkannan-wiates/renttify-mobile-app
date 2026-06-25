import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../common/widgets/renttify_card.dart';
import '../../application/card_listing_state.dart';
import 'explore_category_card.dart';
import 'explore_section_header.dart';

class ExploreRentalContent extends ConsumerWidget {
  const ExploreRentalContent({
    super.key,
    this.searchQuery = '',
  });

  final String searchQuery;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.lg),

        // ── Nearby Available Rentals ──────────────────────────────────
        ExploreSectionHeader(
          title: 'Nearby Available Rentals',
          onViewAllTap: () => context.pushNamed(
            AppRoutes.viewAll,
            queryParameters: {'type': 'rentals'},
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        ref.watch(cardListingStateProvider).when(
              data: (listings) {
                final items = listings
                    .where((e) =>
                        e.type == 'rentals' &&
                        e.categories.contains('explore_nearby') &&
                        (searchQuery.isEmpty ||
                            e.title
                                .toLowerCase()
                                .contains(searchQuery.toLowerCase())))
                    .toList();
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (int i = 0; i < items.length && i < 5; i++) ...[
                          if (i > 0) const SizedBox(width: AppSpacing.md),
                          RenttifyCard(
                            width: (MediaQuery.of(context).size.width - (AppSpacing.md * 3)) / 2,
                            title: items[i].title,
                            imagePath: items[i].imagePath,
                            price: items[i].price,
                            location: items[i].location,
                            views: items[i].views,
                            saves: items[i].saves,
                            isFeatured: items[i].isFeatured,
                            onFavoriteTap: () => ref
                                .read(cardListingStateProvider.notifier)
                                .toggleFavorite(items[i].id),
                            onTap: () => context.pushNamed(
                              AppRoutes.viewDetails,
                              queryParameters: {
                                'providerName': items[i].title,
                                'type': items[i].type,
                              },
                            ),
                          ),
                        ],
                        if (items.length > 5) ...[
                          const SizedBox(width: AppSpacing.md),
                          _ViewAllCard(
                            onTap: () => context.pushNamed(
                              AppRoutes.viewAll,
                              queryParameters: {'type': 'rentals'},
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => const SizedBox.shrink(),
            ),

        const SizedBox(height: AppSpacing.lg),

        // ── Top Rentals in Chennai ────────────────────────────────────
        ExploreSectionHeader(
          title: 'Top Rentals in Chennai',
          onViewAllTap: () => context.pushNamed(
            AppRoutes.viewAll,
            queryParameters: {'type': 'rentals'},
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        ref.watch(cardListingStateProvider).when(
              data: (listings) {
                final items = listings
                    .where((e) =>
                        e.type == 'rentals' &&
                        e.categories.contains('explore_top') &&
                        (searchQuery.isEmpty ||
                            e.title
                                .toLowerCase()
                                .contains(searchQuery.toLowerCase())))
                    .toList();
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (int i = 0; i < items.length && i < 5; i++) ...[
                          if (i > 0) const SizedBox(width: AppSpacing.md),
                          RenttifyCard(
                            width: (MediaQuery.of(context).size.width - (AppSpacing.md * 3)) / 2,
                            title: items[i].title,
                            imagePath: items[i].imagePath,
                            price: items[i].price != null
                                ? '${items[i].price}/month'
                                : null,
                            location: items[i].location,
                            views: items[i].views,
                            saves: items[i].saves,
                            isFeatured: items[i].isFeatured,
                            onFavoriteTap: () => ref
                                .read(cardListingStateProvider.notifier)
                                .toggleFavorite(items[i].id),
                            onTap: () => context.pushNamed(
                              AppRoutes.viewDetails,
                              queryParameters: {
                                'providerName': items[i].title,
                                'type': items[i].type,
                              },
                            ),
                          ),
                        ],
                        if (items.length > 5) ...[
                          const SizedBox(width: AppSpacing.md),
                          _ViewAllCard(
                            onTap: () => context.pushNamed(
                              AppRoutes.viewAll,
                              queryParameters: {'type': 'rentals'},
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => const SizedBox.shrink(),
            ),

        const SizedBox(height: AppSpacing.lg),

        // ── Most Viewed Categories (Rentals) ─────────────────────────
        ExploreSectionHeader(
          title: 'Most Viewed Categories',
          onViewAllTap: () => context.pushNamed(
            AppRoutes.viewAll,
            queryParameters: {'type': 'rentals'},
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: 125,
          child: ListView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            children: const [
              ExploreCategoryCard(
                title: 'Furnitures',
                imagePath: AppImages.popularcategories2,
              ),
              ExploreCategoryCard(
                title: 'Appliances',
                imagePath: AppImages.popularcategories,
              ),
              ExploreCategoryCard(
                title: 'Electronics',
                imagePath: AppImages.popularcategories1,
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.lg),

        // ── All Rentals (2-Column Grid) ──────────────────────────────
        ExploreSectionHeader(
          title: 'All Rentals',
          onViewAllTap: () {},
          showViewAll: false,
        ),
        const SizedBox(height: AppSpacing.sm),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: ref.watch(cardListingStateProvider).when(
                data: (listings) {
                  final items = listings
                      .where((e) =>
                          e.type == 'rentals' &&
                          e.categories.contains('explore_all') &&
                          (searchQuery.isEmpty ||
                              e.title
                                  .toLowerCase()
                                  .contains(searchQuery.toLowerCase())))
                      .toList();
                  return GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: AppSpacing.md,
                    mainAxisSpacing: AppSpacing.md,
                    childAspectRatio: 0.74,
                    children: items.map((item) {
                      return RenttifyCard(
                        title: item.title,
                        imagePath: item.imagePath,
                        price:
                            item.price != null ? '${item.price}/month' : null,
                        location: item.location,
                        views: item.views,
                        saves: item.saves,
                        isFeatured: item.isFeatured,
                        onFavoriteTap: () => ref
                            .read(cardListingStateProvider.notifier)
                            .toggleFavorite(item.id),
                        onTap: () => context.pushNamed(
                          AppRoutes.viewDetails,
                          queryParameters: {
                            'providerName': item.title,
                            'type': item.type,
                          },
                        ),
                      );
                    }).toList(),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, stack) => const SizedBox.shrink(),
              ),
        ),
      ],
    );
  }
}

class _ViewAllCard extends StatelessWidget {
  const _ViewAllCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: AppColors.borderLight,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.renttifyBlue.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_forward_ios,
                    color: AppColors.renttifyBlue, size: 20),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'View All',
                style:
                    AppTextTheme.satoshiViewAll(color: AppColors.renttifyBlue),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
