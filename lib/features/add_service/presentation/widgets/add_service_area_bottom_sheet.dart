import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../location/presentation/pages/choose_location/widgets/location_search_bar.dart';
import '../../../location/presentation/pages/choose_location/widgets/location_search_results.dart';

class AddServiceAreaBottomSheet extends StatefulWidget {
  const AddServiceAreaBottomSheet({super.key});

  @override
  State<AddServiceAreaBottomSheet> createState() =>
      _AddServiceAreaBottomSheetState();
}

class _AddServiceAreaBottomSheetState extends State<AddServiceAreaBottomSheet> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  
  // Mock list of all locations for the search database
  final List<Map<String, String>> _allLocations = [
    {
      'title': 'Navalur',
      'subtitle': 'Chennai, Tamil Nadu',
    },
    {
      'title': 'OMR',
      'subtitle': 'Chennai, Tamil Nadu',
    },
    {
      'title': 'Sholinganallur',
      'subtitle': 'Chennai, Tamil Nadu',
    },
    {
      'title': 'Perungudi',
      'subtitle': 'Chennai, Tamil Nadu',
    },
    {
      'title': 'Tambaram',
      'subtitle': 'Chennai, Tamil Nadu',
    },
    {
      'title': 'Adyar',
      'subtitle': 'Chennai, Tamil Nadu',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, String>> get _filteredResults {
    if (_searchQuery.trim().isEmpty) return _allLocations;
    return _allLocations.where((loc) {
      final title = loc['title']?.toLowerCase() ?? '';
      final subtitle = loc['subtitle']?.toLowerCase() ?? '';
      final query = _searchQuery.toLowerCase();
      return title.contains(query) || subtitle.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.renttifyScaffold,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        top: AppSpacing.md,
        left: AppSpacing.md,
        right: AppSpacing.md,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.borderLight,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          
          const Text(
            'Add Service Area',
            style: TextStyle(
              fontFamily: 'Satoshi',
              fontSize: 20,
              fontVariations: [FontVariation('wght', 800)],
              color: AppColors.textPrimaryLight,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          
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
          const SizedBox(height: AppSpacing.md),
          
          // Constrain list height to avoid overflow when keyboard is up
          Flexible(
            child: SingleChildScrollView(
              child: LocationSearchResultsList(
                filteredResults: _filteredResults,
                selectedLocation: null,
                onResultTap: (locationString) {
                  // Return only the title as the selected area
                  final selectedTitle = locationString.split(',').first.trim();
                  context.pop(selectedTitle);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
