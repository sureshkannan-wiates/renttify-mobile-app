import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../common/widgets/search_filter_bar.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../widgets/explore_header.dart';
import '../../../widgets/explore_big_tab_card.dart';
import '../../../widgets/explore_category_pill.dart';
import '../../../widgets/explore_category_image_pill.dart';
import '../../../widgets/explore_assistance_content.dart';
import '../../../widgets/explore_rental_content.dart';
import '../../../widgets/home_carousel.dart';

class ExplorePage extends ConsumerStatefulWidget {
  const ExplorePage({super.key});

  @override
  ConsumerState<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends ConsumerState<ExplorePage> {
  int _selectedTabIndex = 0; // 0 = Assistance, 1 = Rentals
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
                _selectedTabIndex == 0
                    ? AppColors.assistanceBg
                    : AppColors.rentalBg,
                AppColors.renttifyScaffold,
              ],
              stops: const [0.0, 0.35],
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── 1. Header greeting ──────────────────────────────────────────
                  const ExploreHeader(),

                  const SizedBox(height: AppSpacing.sm),

                  // ── 2. Top Tab Cards (Assistance & Rentals) ─────────────────────
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppSpacing.md)
                            .copyWith(top: AppSpacing.sm),
                    child: Row(
                      children: [
                        Expanded(
                          child: ExploreBigTabCard(
                            index: 0,
                            title: 'Assistance',
                            subtitle: 'Book trusted services',
                            iconPath: AppIcons.assistance,
                            isSelected: _selectedTabIndex == 0,
                            onTap: () => setState(() {
                              _selectedTabIndex = 0;
                              _searchQuery = '';
                              _searchController.clear();
                            }),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: ExploreBigTabCard(
                            index: 1,
                            title: 'Rentals',
                            subtitle: 'Find rental products',
                            iconPath: AppIcons.rental,
                            isSelected: _selectedTabIndex == 1,
                            onTap: () => setState(() {
                              _selectedTabIndex = 1;
                              _searchQuery = '';
                              _searchController.clear();
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.md + AppSpacing.xxs),

                  // ── 3. Horizontal Category List ────────────────────────────────
                  SizedBox(
                    height: 65,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      padding:
                          const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                      children: _buildCategoryList(),
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // ── 4. Search & Filter Bar ─────────────────────────────────────
                  SearchFilterBar(
                    key: ValueKey('explore_search_bar_$_selectedTabIndex'),
                    hintText: _selectedTabIndex == 0
                        ? 'Search for Home Cleaning'
                        : 'Search for Furniture Rentals',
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

                  const SizedBox(height: AppSpacing.lg),

                  // ── 5. Carousel Banner ──────────────────────────────────────────
                  HomeCarousel(
                    key: ValueKey('explore_carousel_$_selectedTabIndex'),
                    imagePaths: _selectedTabIndex == 0
                        ? const [
                            AppImages.carousel,
                            AppImages.trendingServices,
                            AppImages.trendingServices1
                          ]
                        : const [
                            AppImages.featuredRentals,
                            AppImages.featuredRentals1
                          ],
                  ),

                  // ── Tab Content lists ──────────────────────────────────────────
                  if (_selectedTabIndex == 0)
                    ExploreAssistanceContent(searchQuery: _searchQuery)
                  else
                    ExploreRentalContent(searchQuery: _searchQuery),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildCategoryList() {
    if (_selectedTabIndex == 0) {
      return [
        ExploreCategoryPill(
          title: 'All Categories',
          subtitle: '2566 Listed',
          iconPath: AppIcons.allcategories,
          isActive: true,
          selectedTabIndex: _selectedTabIndex,
        ),
        const ExploreCategoryImagePill(
          title: 'Home Cleaning',
          subtitle: '545 Listed',
          imagePath: AppImages.popularcategories,
        ),
        const ExploreCategoryImagePill(
          title: 'Beauty & Wellness',
          subtitle: '320 Listed',
          imagePath: AppImages.popularcategories1,
        ),
        const ExploreCategoryImagePill(
          title: 'Cooking',
          subtitle: '150 Listed',
          imagePath: AppImages.cooking,
        ),
      ];
    } else {
      return [
        ExploreCategoryPill(
          title: 'All Categories',
          subtitle: '1240 Listed',
          iconPath: AppIcons.allcategories,
          isActive: true,
          selectedTabIndex: _selectedTabIndex,
        ),
        const ExploreCategoryImagePill(
          title: 'Furnitures',
          subtitle: '180 Listed',
          imagePath: AppImages.popularcategories2,
        ),
        const ExploreCategoryImagePill(
          title: 'Appliances',
          subtitle: '120 Listed',
          imagePath: AppImages.popularcategories,
        ),
        const ExploreCategoryImagePill(
          title: 'Gadgets',
          subtitle: '95 Listed',
          imagePath: AppImages.popularcategories1,
        ),
      ];
    }
  }
}
