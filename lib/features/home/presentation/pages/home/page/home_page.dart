import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../core/router/app_router.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../common/widgets/renttify_card.dart';
import '../../../../../../common/widgets/search_filter_bar.dart';
import '../../../widgets/home_carousel.dart';
import '../../../widgets/home_category_card.dart';
import '../../../widgets/home_header.dart';
import '../../../widgets/home_section_header.dart';
import '../../main_navigation/page/main_navigation_page.dart';
import '../../../../application/card_listing_state.dart';


class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.renttifyScaffold,
        resizeToAvoidBottomInset: true,
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.rentalBg, Colors.white.withOpacity(0.0)],
              stops: const [0.0, 0.4],
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Header greeting ──────────────────────────────────────────
                  const HomeHeader(),

                  const SizedBox(height: AppSpacing.sm),

                  // ── Search & Filter ──────────────────────────────────────────
                  const SearchFilterBar(
                    hintText: 'Search for Home Cleaning',
                    readOnly: false,
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // ── Image Carousel ───────────────────────────────────────────
                  const HomeCarousel(
                    imagePaths: [
                      AppImages.carousel,
                      AppImages.featuredRentals,
                    ],
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // ── Popular Categories ───────────────────────────────────────
                  HomeSectionHeader(
                    title: 'Popular Categories',
                    onViewAllTap: () {},
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SizedBox(
                    height: 132,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      padding:
                          const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                      children: const [
                        HomeCategoryCard(
                          title: 'Home Cleaning',
                          imagePath: AppImages.popularcategories,
                        ),
                        HomeCategoryCard(
                          title: 'Beauty & Wellness',
                          imagePath: AppImages.popularcategories1,
                        ),
                        HomeCategoryCard(
                          title: 'Furnitures',
                          imagePath: AppImages.popularcategories2,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // ── Trending Services ────────────────────────────────────────
                  HomeSectionHeader(
                    title: 'Trending Services',
                    onViewAllTap: () => context.pushNamed(
                      AppRoutes.viewAll,
                      queryParameters: {'type': 'assistance'},
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ref.watch(cardListingStateProvider).when(
                        data: (listings) {
                          final trending = listings
                              .where((e) => e.categories.contains('home_trending'))
                              .toList();
                          return SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                            child: IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  for (int i = 0; i < trending.length && i < 5; i++) ...[
                                    if (i > 0) const SizedBox(width: AppSpacing.md),
                                    RenttifyCard(
                                      width: (MediaQuery.of(context).size.width - (AppSpacing.md * 3)) / 2,
                                      title: trending[i].title,
                                      imagePath: trending[i].imagePath,
                                      rating: trending[i].rating,
                                      views: trending[i].views,
                                      saves: trending[i].saves,
                                      tags: trending[i].tags,
                                      isFeatured: trending[i].isFeatured,
                                      onFavoriteTap: () => ref
                                          .read(cardListingStateProvider.notifier)
                                          .toggleFavorite(trending[i].id),
                                      onTap: () => context.pushNamed(
                                        AppRoutes.viewDetails,
                                        queryParameters: {
                                          'providerName': trending[i].title,
                                          'type': trending[i].type,
                                        },
                                      ),
                                    ),
                                  ],
                                  if (trending.length >= 5) ...[
                                    const SizedBox(width: AppSpacing.md),
                                    _ViewAllCard(
                                      onTap: () => context.pushNamed(
                                        AppRoutes.viewAll,
                                        queryParameters: {'type': 'assistance'},
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          );
                        },
                        loading: () => const Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        error: (err, stack) => const SizedBox.shrink(),
                      ),

                  const SizedBox(height: AppSpacing.lg),

                  // ── Featured Rentals ─────────────────────────────────────────
                  HomeSectionHeader(
                    title: 'Featured Rentals',
                    onViewAllTap: () => context.pushNamed(
                      AppRoutes.viewAll,
                      queryParameters: {'type': 'rentals'},
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ref.watch(cardListingStateProvider).when(
                        data: (listings) {
                          final featured = listings
                              .where((e) => e.categories.contains('home_featured'))
                              .toList();
                          return SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                            child: IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  for (int i = 0; i < featured.length && i < 5; i++) ...[
                                    if (i > 0) const SizedBox(width: AppSpacing.md),
                                    RenttifyCard(
                                      width: (MediaQuery.of(context).size.width - (AppSpacing.md * 3)) / 2,
                                      title: featured[i].title,
                                      imagePath: featured[i].imagePath,
                                      price: featured[i].price,
                                      location: featured[i].location,
                                      views: featured[i].views,
                                      saves: featured[i].saves,
                                      isFeatured: featured[i].isFeatured,
                                      onFavoriteTap: () => ref
                                          .read(cardListingStateProvider.notifier)
                                          .toggleFavorite(featured[i].id),
                                      onTap: () => context.pushNamed(
                                        AppRoutes.viewDetails,
                                        queryParameters: {
                                          'providerName': featured[i].title,
                                          'type': featured[i].type,
                                        },
                                      ),
                                    ),
                                  ],
                                  if (featured.length >= 5) ...[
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
                        loading: () => const Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        error: (err, stack) => const SizedBox.shrink(),
                      ),


                  const SizedBox(
                      height: 100), // padding to scroll past floating button
                ],
              ),
            ),
          ),
        ),
      ),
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
