import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../core/router/app_router.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../explore/page/explore_page.dart';
import '../../favourites/page/favourites_page.dart';
import '../../home/page/home_page.dart';
import '../widgets/add_service_rental_sheet.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => MainNavigationPageState();
}

class MainNavigationPageState extends State<MainNavigationPage> {
  late final PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void selectTab(int index) {
    _onTabTapped(index);
  }

  void _onTabTapped(int index) {
    _pageController.jumpToPage(index);
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: const [
          HomePage(),
          ExplorePage(),
          FavouritesPage(),
        ],
      ),
      floatingActionButton: SizedBox(
        height: 34, // Forces the exact smaller height you want
        child: FloatingActionButton.extended(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) => AddServiceRentalSheet(
                onAddRental: () {
                  context.pushNamed(AppRoutes.addRental);
                },
                onAddService: () {
                  context.pushNamed(AppRoutes.addServiceProfile);
                },
              ),
            );
          },
          backgroundColor: AppColors.addButton,
          elevation: 4,
          // Keep vertical padding at 0 so it centers nicely within the restricted height
          extendedPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.round),
          ),
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(0),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: Icon(Icons.add, color: AppColors.addButton, size: 15),
              ),
              const SizedBox(width: 6),
              const Text(
                'Add',
                style: TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 13,
                  fontVariations: [FontVariation('wght', 700)],
                  color: Colors.white,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(
            left: AppSpacing.md,
            right: AppSpacing.md,
            bottom: AppSpacing.md,
          ),
          child: Container(
            height: 72,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppRadius.round),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
              border: Border.all(color: const Color(0xFFF1F1F1), width: 1),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xxs, vertical: AppSpacing.xxs),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: _buildNavItem(
                      index: 0,
                      label: 'Home',
                      selectedIcon: AppIcons.homeSelected,
                      unselectedIcon: AppIcons.home,
                    ),
                  ),
                  Expanded(
                    child: _buildNavItem(
                      index: 1,
                      label: 'Explore',
                      selectedIcon: AppIcons.exploreSelected,
                      unselectedIcon: AppIcons.explore,
                    ),
                  ),
                  Expanded(
                    child: _buildNavItem(
                      index: 2,
                      label: 'Favourites',
                      selectedIcon: AppIcons.favouriteSelected,
                      unselectedIcon: AppIcons.favourite,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required String label,
    required String selectedIcon,
    required String unselectedIcon,
  }) {
    final isSelected = _currentIndex == index;

    return GestureDetector(
      onTap: () => _onTabTapped(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg, // Fixed padding
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8EDFB) : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.round),
        ),
        child: Center(
          // Center content within the Expanded space
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, animation) {
                  return ScaleTransition(
                    scale: animation,
                    child: FadeTransition(opacity: animation, child: child),
                  );
                },
                child: SvgPicture.asset(
                  isSelected ? selectedIcon : unselectedIcon,
                  key: ValueKey<bool>(isSelected),
                  width: 24,
                  height: 24,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 250),
                style: TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 12,
                  fontVariations: [
                    FontVariation('wght', isSelected ? 800 : 500),
                  ],
                  color: isSelected
                      ? AppColors.renttifyBlue
                      : Colors.grey.shade600,
                  letterSpacing: -0.3,
                ),
                child: Text(label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
