import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/constants/app_fonts.dart';

/// Collapsible Image SliverAppBar for the details page.
class DetailsSliverAppBar extends StatelessWidget {
  final String providerName;
  final String type;
  final bool showAppBarTitle;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final String imagePath;
  final String subtitle;

  const DetailsSliverAppBar({
    super.key,
    required this.providerName,
    required this.type,
    required this.showAppBarTitle,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.imagePath,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 275,
      toolbarHeight: 76.0,
      pinned: true,
      floating: false,
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.renttifyScaffold,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      title: AnimatedOpacity(
        opacity: showAppBarTitle ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 200),
        child: IgnorePointer(
          ignoring: !showAppBarTitle,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      providerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 23,
                        fontVariations: [FontVariation('wght', 800)],
                        color: AppColors.textSecondaryLight,
                        letterSpacing: -1,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.verified,
                    size: 18,
                    color: Color(0xFF0EA5E9),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.callBg,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: Colors.black.withValues(alpha: 0.1),
                      ),
                    ),
                    child: const Text(
                      'FEATURED',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 12,
                        fontVariations: [FontVariation('wght', 700)],
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: AppFonts.satoshi,
                  fontSize: 16,
                  fontVariations: [FontVariation('wght', 500)],
                  color: AppColors.textSecondaryLight,
                  letterSpacing: -0.8,
                ),
              ),
            ],
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              imagePath,
              fit: BoxFit.cover,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.3),
                    Colors.transparent,
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.1),
                  ],
                  stops: const [0.0, 0.2, 0.8, 1.0],
                ),
              ),
            ),
          ],
        ),
      ),
      leadingWidth: showAppBarTitle ? 56.0 : 120.0,
      leading: Padding(
        padding: const EdgeInsets.only(left: AppSpacing.md),
        child: GestureDetector(
          onTap: () => context.pop(),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                AppIcons.back,
                width: 28,
                height: 28,
                colorFilter: const ColorFilter.mode(
                  AppColors.textSecondaryLight,
                  BlendMode.srcIn,
                ),
              ),
              if (!showAppBarTitle) ...[
                const SizedBox(width: 8),
                Text(
                  'Back',
                  style: AppTextTheme.satoshiBackText(
                    color: AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        AnimatedOpacity(
          opacity: showAppBarTitle ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 200),
          child: IgnorePointer(
            ignoring: !showAppBarTitle,
            child: Padding(
              padding: const EdgeInsets.only(right: AppSpacing.md),
              child: GestureDetector(
                onTap: onFavoriteTap,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(
                      color: AppColors.borderLight,
                    ),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      AppIcons.heart,
                      width: 14,
                      height: 14,
                      colorFilter: ColorFilter.mode(
                        isFavorite ? Colors.red : AppColors.textSecondaryLight,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
