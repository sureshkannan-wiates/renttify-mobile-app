import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../common/widgets/loading_widget.dart';
import '../../../../../../common/widgets/error_state.dart';
import '../../../../application/provider_detail_state.dart';
import '../widgets/service_details_sheet.dart';
import '../widgets/gradient_tab_indicator.dart';
import '../widgets/sliver_app_bar_delegate.dart';
import '../widgets/details_bottom_nav_bar.dart';
import '../widgets/details_sliver_app_bar.dart';
import '../widgets/details_header_section.dart';
import '../widgets/pricing_tab_view.dart';
import '../widgets/about_tab_view.dart';
import '../widgets/services_tab_view.dart';
import '../widgets/reviews_tab_view.dart';
import '../widgets/gallery_tab_view.dart';

/// Screen displaying provider or rental item details.
class ViewDetailsPage extends ConsumerStatefulWidget {
  const ViewDetailsPage({
    super.key,
    required this.providerName,
    required this.type,
  });

  final String providerName;
  final String type; // 'rentals' or 'assistance'

  @override
  ConsumerState<ViewDetailsPage> createState() => _ViewDetailsPageState();
}

class _ViewDetailsPageState extends ConsumerState<ViewDetailsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late ScrollController _scrollController;
  bool _isFavorite = false;
  bool _showAppBarTitle = false;

  @override
  void initState() {
    super.initState();
    final tabLength = widget.type == 'rentals' ? 3 : 4;
    _tabController = TabController(length: tabLength, vsync: this);
    _tabController.addListener(_handleTabSelection);
    _scrollController = ScrollController();
    _scrollController.addListener(_handleScroll);
  }

  void _handleTabSelection() {
    if (!mounted) return;
    setState(() {}); // Rebuild bottom bar starting price on tab switch
  }

  void _handleScroll() {
    if (!mounted) return;
    final statusBarHeight = MediaQuery.of(context).padding.top;
    final collapseLimit = 275.0 - 76.0 - statusBarHeight;
    final showTitle = _scrollController.offset >= collapseLimit;
    if (showTitle != _showAppBarTitle) {
      setState(() {
        _showAppBarTitle = showTitle;
      });
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabSelection);
    _tabController.dispose();
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _openDetailsBottomSheet(String serviceName) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ServiceDetailsSheet(serviceName: serviceName),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isRentals = widget.type == 'rentals';
    final detailState = ref.watch(providerDetailStateProvider(widget.providerName));

    return detailState.when(
      loading: () => const Scaffold(
        backgroundColor: AppColors.renttifyScaffold,
        body: LoadingWidget(message: 'Loading details...'),
      ),
      error: (error, stackTrace) => Scaffold(
        backgroundColor: AppColors.renttifyScaffold,
        body: ErrorStateWidget(
          errorMessage: error.toString(),
          onRetry: () => ref.invalidate(providerDetailStateProvider(widget.providerName)),
        ),
      ),
      data: (providerDetail) {
        if (providerDetail == null) {
          return const Scaffold(
            backgroundColor: AppColors.renttifyScaffold,
            body: ErrorStateWidget(
              errorMessage: 'Details not found',
            ),
          );
        }

        final String imagePath = providerDetail.gallery.isNotEmpty
            ? providerDetail.gallery.first
            : (isRentals ? AppImages.featuredRentals : AppImages.trendingServices);
        final String rating = providerDetail.rating;
        final String location = providerDetail.location;
        final String subtitle = providerDetail.subtitle;

        final List<String> tags = isRentals
            ? [providerDetail.about['Material'] ?? 'Furniture']
            : providerDetail.services.map((s) => s.title).toList();

        String bottomStartPrice = 'N/A';
        if (isRentals) {
          final prices = providerDetail.rentalPrices;
          if (prices != null && prices.isNotEmpty) {
            if (_tabController.index == 0) {
              final promo = prices.last;
              bottomStartPrice = '${promo.price} / ${promo.duration}';
            } else {
              final base = prices.first;
              bottomStartPrice = '${base.price} / ${base.duration}';
            }
          }
        } else {
          if (providerDetail.services.isNotEmpty) {
            if (_tabController.index == 1) {
              final dailyService = providerDetail.services.first;
              bottomStartPrice = dailyService.price;
            } else {
              final monthlyService = providerDetail.services.firstWhere(
                (s) => s.title.toLowerCase().contains('deep') || s.price.contains('month'),
                orElse: () => providerDetail.services.first,
              );
              bottomStartPrice = monthlyService.price;
            }
          }
        }

        return Scaffold(
          backgroundColor: AppColors.renttifyScaffold,
          body: Stack(
            children: [
              NestedScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                headerSliverBuilder: (context, innerBoxIsScrolled) {
                  return [
                    DetailsSliverAppBar(
                      providerName: providerDetail.providerName,
                      type: widget.type,
                      showAppBarTitle: _showAppBarTitle,
                      isFavorite: _isFavorite,
                      onFavoriteTap: () => setState(() => _isFavorite = !_isFavorite),
                      imagePath: imagePath,
                      subtitle: subtitle,
                    ),
                    SliverToBoxAdapter(
                      child: DetailsHeaderSection(
                        providerName: providerDetail.providerName,
                        subtitle: subtitle,
                        rating: rating,
                        location: location,
                        tags: tags,
                        isFavorite: _isFavorite,
                        onFavoriteTap: () => setState(() => _isFavorite = !_isFavorite),
                        isRentals: isRentals,
                        views: providerDetail.views,
                        saves: providerDetail.saves,
                        contacts: providerDetail.contacts,
                        experience: providerDetail.experience,
                        description: providerDetail.description,
                        serviceAreas: providerDetail.serviceAreas,
                      ),
                    ),
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: SliverAppBarDelegate(
                        TabBar(
                          controller: _tabController,
                          indicator: const GradientTabIndicator(
                            indicatorHeight: 3.0,
                            gradient: LinearGradient(
                              colors: [
                                AppColors.renttifyBlueLight,
                                AppColors.renttifyBlue,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          indicatorSize: TabBarIndicatorSize.tab,
                          tabs: isRentals
                              ? [
                                  _GradientTab(text: 'Pricing', index: 0, tabController: _tabController),
                                  _GradientTab(text: 'Reviews', index: 1, tabController: _tabController),
                                  _GradientTab(text: 'Gallery', index: 2, tabController: _tabController),
                                ]
                              : [
                                  _GradientTab(text: 'About', index: 0, tabController: _tabController),
                                  _GradientTab(text: 'Services', index: 1, tabController: _tabController),
                                  _GradientTab(text: 'Reviews', index: 2, tabController: _tabController),
                                  _GradientTab(text: 'Gallery', index: 3, tabController: _tabController),
                                ],
                        ),
                      ),
                    ),
                  ];
                },
                body: TabBarView(
                  controller: _tabController,
                  children: isRentals
                      ? [
                          PricingTabView(rentalPrices: providerDetail.rentalPrices ?? []),
                          ReviewsTabView(reviews: providerDetail.reviews),
                          GalleryTabView(images: providerDetail.gallery),
                        ]
                      : [
                          AboutTabView(
                            about: providerDetail.about,
                            description: providerDetail.description,
                            serviceAreas: providerDetail.serviceAreas,
                            shifts: providerDetail.shifts,
                          ),
                          ServicesTabView(
                            onServiceTap: _openDetailsBottomSheet,
                            services: providerDetail.services,
                          ),
                          ReviewsTabView(reviews: providerDetail.reviews),
                          GalleryTabView(images: providerDetail.gallery),
                        ],
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: DetailsBottomNavBar(
                  priceText: bottomStartPrice,
                  onCallTap: () {},
                  onWhatsAppTap: () {},
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _GradientTab extends StatelessWidget {
  final String text;
  final int index;
  final TabController tabController;

  const _GradientTab({
    required this.text,
    required this.index,
    required this.tabController,
  });

  @override
  Widget build(BuildContext context) {
    return Tab(
      child: AnimatedBuilder(
        animation: tabController,
        builder: (context, child) {
          final isSelected = tabController.index == index;

          if (isSelected) {
            return ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [
                  AppColors.renttifyBlueLight,
                  AppColors.renttifyBlue,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ).createShader(bounds),
              child: Text(
                text,
                style: const TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 18,
                  fontVariations: [FontVariation('wght', 700)],
                  color: Colors.white,
                  letterSpacing: -1,
                ),
              ),
            );
          } else {
            return Text(
              text,
              style: const TextStyle(
                fontFamily: AppFonts.satoshi,
                fontSize: 18,
                fontVariations: [FontVariation('wght', 500)],
                color: AppColors.aboutTitle,
                letterSpacing: -1,
              ),
            );
          }
        },
      ),
    );
  }
}
