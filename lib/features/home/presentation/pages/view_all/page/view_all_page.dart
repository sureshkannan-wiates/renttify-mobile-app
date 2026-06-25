import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/widgets/renttify_horizontal_card.dart';
import '../../../../../../common/widgets/search_filter_bar.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/router/app_router.dart';
import '../../../../../../common/widgets/app_back_nav_bar.dart';
import '../../../../application/card_listing_state.dart';


class ViewAllPage extends ConsumerStatefulWidget {
  const ViewAllPage({
    super.key,
    required this.type,
  });

  final String type; // 'rentals' or 'assistance'

  @override
  ConsumerState<ViewAllPage> createState() => _ViewAllPageState();
}

class _ViewAllPageState extends ConsumerState<ViewAllPage> {
  String _searchQuery = '';
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final listingsAsync = ref.watch(cardListingStateProvider);
    final isRentals = widget.type == 'rentals';
    final titleText = isRentals
        ? 'Nearby Available Rentals (120)'
        : 'Nearby Available Assistance (120)';
    final searchHint =
        isRentals ? 'Search for Sofa' : 'Search for Home Cleaning';

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.renttifyScaffold,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── 1. Custom Back Button Header ─────────────────────────────────
              const AppBackNavBar(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xxs,
                ),
                textColor: AppColors.textSecondaryLight,
              ),

              // ── 2. Screen Title ──────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: 0,
                ),
                child: Text(
                  titleText,
                  style: AppTextTheme.satoshiScreenTitle(
                    color: AppColors.textSecondaryLight,
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.sm),

              // ── 3. Common Search & Filter Bar ────────────────────────────────
              SearchFilterBar(
                hintText: searchHint,
                controller: _searchController,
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

              // ── 4. Listings List View ────────────────────────────────────────
              Expanded(
                child: listingsAsync.when(
                  data: (listings) {
                    final items = listings
                        .where((e) =>
                            e.type == widget.type &&
                            e.categories.contains('view_all') &&
                            (_searchQuery.isEmpty ||
                                e.title.toLowerCase().contains(_searchQuery.toLowerCase())))
                        .toList();

                    return ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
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
                              'type': widget.type,
                            },
                          ),
                          onCallNowTap: () {
                            // Open phone call or log action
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
    );
  }
}
