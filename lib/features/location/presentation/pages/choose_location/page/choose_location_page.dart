import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/widgets/renttify_button.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/constants/text_constants.dart';
import '../../../../../../core/router/app_router.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../widgets/location_search_bar.dart';
import '../widgets/location_search_results.dart';
import '../widgets/popular_cities_grid.dart';
import '../widgets/use_current_location_card.dart';

class ChooseLocationPage extends StatefulWidget {
  const ChooseLocationPage({super.key});

  @override
  State<ChooseLocationPage> createState() => _ChooseLocationPageState();
}

class _ChooseLocationPageState extends State<ChooseLocationPage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  String? _selectedLocation;
  bool _isDetectingLocation = false;

  // Mock list of all locations for the search database
  final List<Map<String, String>> _allLocations = [
    {
      'title': 'Nehru Pond',
      'subtitle': '142, main road, Tambaram',
    },
    {
      'title': 'Tambaram East Railway Station',
      'subtitle': '142, main road, Tambaram',
    },
    {
      'title': 'Tambaram Bus Stand',
      'subtitle': '142, main road, Tambaram',
    },
    {
      'title': 'Adyar Flyover',
      'subtitle': 'Adyar, Chennai, Tamil Nadu',
    },
    {
      'title': 'Indiranagar Metro Station',
      'subtitle': '100 Feet Rd, Bangalore, Karnataka',
    },
    {
      'title': 'Gandhipuram Bus Stand',
      'subtitle': 'Cross Cut Rd, Coimbatore, Tamil Nadu',
    },
  ];

  // Popular cities list
  final List<Map<String, String>> _popularCities = [
    {
      'name': 'Chennai',
      'state': 'Tamil Nadu',
    },
    {
      'name': 'Bangalore',
      'state': 'Karnataka',
    },
    {
      'name': 'Coimbatore',
      'state': 'Tamil Nadu',
    },
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, String>> get _filteredResults {
    if (_searchQuery.trim().isEmpty) return [];
    return _allLocations.where((loc) {
      final title = loc['title']?.toLowerCase() ?? '';
      final subtitle = loc['subtitle']?.toLowerCase() ?? '';
      final query = _searchQuery.toLowerCase();
      return title.contains(query) || subtitle.contains(query);
    }).toList();
  }

  Future<void> _handleUseCurrentLocation() async {
    if (_isDetectingLocation) return;

    setState(() {
      _isDetectingLocation = true;
      _selectedLocation = null;
    });

    // Simulate location detection latency
    await Future.delayed(const Duration(milliseconds: 1500));

    if (mounted) {
      setState(() {
        _isDetectingLocation = false;
        _selectedLocation = 'Tambaram East Railway Station (Current Location)';
        _searchController.text = 'Tambaram'; // fill search or select directly
        _searchQuery = 'Tambaram';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Current location detected successfully!'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final showSearchResults = _searchQuery.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.renttifyScaffold,
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.xs,
            AppSpacing.md,
            AppSpacing.md,
          ),
          child: RenttifyButton(
            buttonKey: const Key('choose_location_continue_button'),
            label: TextConstants.continueText,
            isEnabled: _selectedLocation != null,
            onTap: () {
              // Complete selection and navigate home
              context.go(AppRoutes.homePath);
            },
            showArrow: true,
          ),
        ),
      ),
      body: Stack(
        children: [
          // Background Header Image
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              AppImages.locationHeaderImage,
              fit: BoxFit.fitWidth,
            ),
          ),
          // Content
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Content
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.lg,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Back Button & Title Row
                      Row(
                        children: [
                          GestureDetector(
                            key: const Key('choose_location_back_button'),
                            onTap: () => context.pop(),
                            child: Container(
                              padding: const EdgeInsets.all(AppSpacing.xs),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                              ),
                              child: SvgPicture.asset(
                                AppIcons.back,
                                width: 28,
                                height: 28,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.textPrimaryLight,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xxs),
                          Text(
                            TextConstants.chooseLocationTitle,
                            style: const TextStyle(
                              fontFamily: 'Satoshi',
                              fontSize: 24,
                              fontVariations: [FontVariation('wght', 800)],
                              color: AppColors.textPrimaryLight,
                              letterSpacing: -1,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      // Subtitle
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.75,
                        child: Text(
                          TextConstants.chooseLocationSubtitle,
                          style: const TextStyle(
                            fontFamily: 'Satoshi',
                            fontSize: 16,
                            fontVariations: [FontVariation('wght', 500)],
                            color: AppColors.textSecondaryLight,
                            height: 1.4,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.sm),

              // ── Scrollable Body Content ───────────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Search Input Bar ────────────────────────────────────────
                      LocationSearchBar(
                        controller: _searchController,
                        onChanged: (val) {
                          setState(() {
                            _searchQuery = val;
                          });
                        },
                        onClear: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      ),

                      const SizedBox(height: AppSpacing.sm),

                      // ── Use Current Location Card ───────────────────────────────
                      UseCurrentLocationCard(
                        onTap: _handleUseCurrentLocation,
                        isDetecting: _isDetectingLocation,
                      ),

                      const SizedBox(height: AppSpacing.lg),

                      // ── Dynamic Section: Popular Cities VS Search Results ────────
                      if (!showSearchResults)
                        PopularCitiesGrid(
                          popularCities: _popularCities,
                          selectedLocation: _selectedLocation,
                          onCityTap: (cityName) {
                            setState(() {
                              _selectedLocation = cityName;
                            });
                          },
                        )
                      else
                        LocationSearchResultsList(
                          filteredResults: _filteredResults,
                          selectedLocation: _selectedLocation,
                          onResultTap: (locationString) {
                            setState(() {
                              _selectedLocation = locationString;
                            });
                          },
                        ),
                      const SizedBox(height: AppSpacing.xxl),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
