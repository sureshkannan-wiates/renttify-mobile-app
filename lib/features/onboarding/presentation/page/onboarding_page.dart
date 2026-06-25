import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_images.dart';
import '../../../../../core/constants/text_constants.dart';
import '../../../../../core/router/app_router.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../application/onboarding_state.dart';
import '../widgets/onboarding_button.dart';
import '../widgets/onboarding_data.dart';
import '../widgets/onboarding_dot_indicator.dart';
import '../widgets/onboarding_slide.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  late final PageController _pageController;

  static const int _lastIndex = 2; // kOnboardingItems.length - 1

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentPage = ref.watch(onboardingNotifierProvider);
    final isLastPage = currentPage == _lastIndex;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top bar: logo + optional Skip ──────────────────────────────
            _OnboardingTopBar(
              showSkip: !isLastPage,
              onSkip: _navigateToLogin,
            ),

            // ── PageView (slides) ───────────────────────────────────────────
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: kOnboardingItems.length,
                onPageChanged: (index) {
                  ref.read(onboardingNotifierProvider.notifier).goToPage(index);
                },
                itemBuilder: (context, index) {
                  return OnboardingSlide(
                    item: kOnboardingItems[index],
                    backgroundImage: AppImages.splashBackground,
                  );
                },
              ),
            ),

            // ── Dot indicator ───────────────────────────────────────────────
            OnboardingDotIndicator(
              count: kOnboardingItems.length,
              currentIndex: currentPage,
            ),

            const SizedBox(height: AppSpacing.xl),

            // ── CTA button ──────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: OnboardingButton(
                label: isLastPage ? TextConstants.onboardingGetStarted : TextConstants.onboardingNext,
                onTap: _onButtonTap,
              ),
            ),

            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }

  // ── Handlers ───────────────────────────────────────────────────────────────

  void _onButtonTap() {
    final currentPage = ref.read(onboardingNotifierProvider);
    if (currentPage < _lastIndex) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  Future<void> _finishOnboarding() async {
    await ref.read(onboardingNotifierProvider.notifier).completeOnboarding();
    if (mounted) _navigateToLogin();
  }

  void _navigateToLogin() => context.go(AppRoutes.loginPath);
}

// ─── Top Bar ──────────────────────────────────────────────────────────────────

class _OnboardingTopBar extends StatelessWidget {
  const _OnboardingTopBar({
    required this.showSkip,
    required this.onSkip,
  });

  final bool showSkip;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xl,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Renttify logo (same as splash)
          Image.asset(
            AppImages.brandTextLogo,
            height: 32,
          ),

          // Skip button — hidden on the last slide
          if (showSkip)
            _SkipButton(onTap: onSkip)
          else
            const SizedBox(width: 64), // keep logo left-aligned on last page
        ],
      ),
    );
  }
}

// ─── Skip Button ─────────────────────────────────────────────────────────────

class _SkipButton extends StatelessWidget {
  const _SkipButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xxs + 2,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE9E9E9), width: 1.2),
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Text(
          TextConstants.onboardingSkip,
          style: AppTextTheme.satoshiLabel(
            color: AppColors.skipColor,
          ),
        ),
      ),
    );
  }
}
