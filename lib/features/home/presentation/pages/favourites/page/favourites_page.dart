import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/widgets/empty_state.dart';
import '../../../../../../common/widgets/renttify_horizontal_card.dart';
import '../../../../../../common/widgets/search_filter_bar.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/router/app_router.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../create_profile/application/create_profile_state.dart';
import '../../../../application/card_listing_state.dart';


class FavouritesPage extends ConsumerStatefulWidget {
  const FavouritesPage({super.key});

  @override
  ConsumerState<FavouritesPage> createState() => _FavouritesPageState();
}

class _FavouritesPageState extends ConsumerState<FavouritesPage> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(createProfileNotifierProvider);
    final listingsAsync = ref.watch(cardListingStateProvider);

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
              colors: [
                AppColors.favouriteBgGradientStart.withOpacity(0.4),
                AppColors.renttifyScaffold,
              ],
              stops: const [0.0, 0.4],
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── 1. Header Greeting (similar to HomeScreen) ─────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Good Morning',
                            style: AppTextTheme.satoshiHeaderGreeting(
                              color: AppColors.textSecondaryLight,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              SvgPicture.asset(
                                AppIcons.homeLocationPin,
                                width: 14,
                                height: 14,
                              ),
                              const SizedBox(width: AppSpacing.xxs),
                              Text(
                                'Tambaram, Chennai',
                                style: AppTextTheme.satoshiLocationSmall(
                                  color: AppColors.textSecondaryLight,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.xxs),
                              const Icon(
                                Icons.keyboard_arrow_down,
                                size: 16,
                                color: AppColors.textSecondaryLight,
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          // Profile Avatar
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: profileState.profileImage != null
                                  ? Image.file(
                                      profileState.profileImage!,
                                      fit: BoxFit.cover,
                                  )
                                  : Container(
                                      color: AppColors.profileImageBg,
                                      padding: const EdgeInsets.all(AppSpacing.xs),
                                      child: SvgPicture.asset(
                                        AppIcons.profileIcon,
                                        colorFilter: const ColorFilter.mode(
                                          AppColors.renttifyBlue,
                                          BlendMode.srcIn,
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

                const SizedBox(height: AppSpacing.xs),

                // ── 2. Search & Filter Bar ─────────────────────────────────────
                SearchFilterBar(
                  hintText: 'Search in Favourites',
                  readOnly: false,
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val;
                    });
                  },
                  onClear: () {
                    setState(() {
                      _searchQuery = '';
                    });
                  },
                ),

                const SizedBox(height: AppSpacing.md),

                // ── 3. Favorites Listings / Empty State ────────────────────────
                Expanded(
                  child: listingsAsync.when(
                    data: (listings) {
                      final favorites = listings
                          .where((e) =>
                              e.isFavorite &&
                              (_searchQuery.isEmpty ||
                                  e.title.toLowerCase().contains(_searchQuery.toLowerCase())))
                          .toList();
                      
                      if (favorites.isEmpty) {
                        return const Center(
                          child: EmptyStateWidget(
                            title: 'Your Favourites',
                            description: 'Keep track of services and rentals you are interested in.',
                            icon: Icons.favorite_border,
                          ),
                        );
                      }

                      return ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.only(bottom: 120), // spacing for floating navigation bar
                        itemCount: favorites.length,
                        itemBuilder: (context, index) {
                          final item = favorites[index];

                          return RenttifyHorizontalCard(
                            imagePath: item.imagePath,
                            title: item.title,
                            views: item.views,
                            saves: item.saves,
                            contacts: item.contacts,
                            onViewDetailsTap: () => context.pushNamed(
                              AppRoutes.viewDetails,
                              queryParameters: {
                                'providerName': item.title,
                                'type': item.type,
                              },
                            ),
                            onCallNowTap: () {
                              // Action for Call Now
                            },
                            rating: item.rating,
                            price: item.price,
                            location: item.location,
                            tags: item.tags,
                            isFeatured: item.isFeatured,
                            isVerified: item.isVerified,
                            isFavorite: item.isFavorite,
                            onFavoriteTap: () => ref
                                .read(cardListingStateProvider.notifier)
                                .toggleFavorite(item.id),
                          );
                        },
                      );
                    },
                    loading: () => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    error: (err, stack) => const SizedBox.shrink(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
