import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class HomeCarousel extends StatefulWidget {
  final List<String> imagePaths;
  final Color? activeIndicatorColor;
  final double aspectRatio;
  final bool autoPlay;

  const HomeCarousel({
    super.key,
    required this.imagePaths,
    this.activeIndicatorColor,
    this.aspectRatio = 2.8,
    this.autoPlay = true,
  });

  @override
  State<HomeCarousel> createState() => _HomeCarouselState();
}

class _HomeCarouselState extends State<HomeCarousel> {
  int _currentIndex = 0;
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    if (widget.imagePaths.isEmpty) return const SizedBox.shrink();

    final activeColor = widget.activeIndicatorColor ?? AppColors.addButton;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        children: [
          CarouselSlider(
            carouselController: _controller,
            options: CarouselOptions(
              aspectRatio: widget.aspectRatio,
              viewportFraction: 1.0,
              autoPlay: widget.imagePaths.length > 1 && widget.autoPlay,
              autoPlayInterval: const Duration(seconds: 4),
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              autoPlayCurve: Curves.fastOutSlowIn,
              enlargeCenterPage: false,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentIndex = index;
                });
              },
            ),
            items: widget.imagePaths.map((imagePath) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.xl),
                child: _buildImage(imagePath),
              );
            }).toList(),
          ),
          if (widget.imagePaths.length > 1) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: widget.imagePaths.asMap().entries.map((entry) {
                final isSelected = _currentIndex == entry.key;
                return GestureDetector(
                  onTap: () => _controller.animateToPage(entry.key),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    width: isSelected ? 16.0 : 6.0,
                    height: 6.0,
                    margin: const EdgeInsets.symmetric(horizontal: 3.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.round),
                      color: isSelected
                          ? activeColor
                          : AppColors.divider,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildImage(String path) {
    if (path.startsWith('http') || path.startsWith('https')) {
      return Image.network(
        path,
        fit: BoxFit.cover,
        width: double.infinity,
      );
    } else {
      return Image.asset(
        path,
        fit: BoxFit.cover,
        width: double.infinity,
      );
    }
  }
}
