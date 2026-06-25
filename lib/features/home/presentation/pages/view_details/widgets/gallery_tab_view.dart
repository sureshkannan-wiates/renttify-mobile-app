import 'package:flutter/material.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/constants/app_fonts.dart';

/// Tab view showing grid of images for the gallery.
class GalleryTabView extends StatelessWidget {
  final List<String> images;

  const GalleryTabView({
    super.key,
    required this.images,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.md, AppSpacing.md, AppSpacing.md, 100),
      children: [
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Gallery',
              style: TextStyle(
                fontFamily: AppFonts.satoshi,
                fontSize: 17,
                fontVariations: const [FontVariation('wght', 600)],
                color: AppColors.aboutTitle.withValues(alpha: 0.5),
                letterSpacing: -0.8,
              ),
            ),
          ],
        ),
        if (images.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Center(
              child: Text(
                'No images available.',
                style: TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 15,
                  fontVariations: const [FontVariation('wght', 500)],
                  color: AppColors.aboutTitle.withValues(alpha: 0.5),
                  letterSpacing: -0.5,
                ),
              ),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppSpacing.sm,
              mainAxisSpacing: AppSpacing.sm,
              childAspectRatio: 1.1,
            ),
            padding: const EdgeInsets.symmetric(vertical: 12),
            itemCount: images.length,
            itemBuilder: (context, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.md),
                child: Image.asset(
                  images[index],
                  fit: BoxFit.cover,
                ),
              );
            },
          ),
      ],
    );
  }
}
