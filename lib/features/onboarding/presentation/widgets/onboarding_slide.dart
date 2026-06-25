import 'package:flutter/material.dart';
import '../../application/onboarding_state.dart';
import '../../../../../core/theme/app_theme.dart';

/// A single slide in the onboarding PageView.
///
/// Composed of:
///  • a full-bleed background image (city skyline fades in via [splashBackground])
///  • a phone-mockup hero image centered in the upper half
///  • a RichText title with per-word accent colours
///  • a short description paragraph
class OnboardingSlide extends StatelessWidget {
  const OnboardingSlide({
    super.key,
    required this.item,
    required this.backgroundImage,
  });

  final OnboardingItem item;

  /// The shared city skyline background asset path.
  final String backgroundImage;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: AppSpacing.md),
                _OnboardingTitle(parts: item.titleParts),
              ],
            ),
          ),
        ),
        // ── Hero image with background ──────────────────────────────────────
        Expanded(
          flex: 6,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              // City skyline bottom
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Image.asset(
                  backgroundImage,
                  width: double.infinity,
                  fit: BoxFit.fitWidth,
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 115,
                height: 237,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        const Color(0xFFBFDAFD).withOpacity(0.0),
                        const Color(0xFFBFDAFD).withOpacity(0.5),
                        Colors.white,
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    ),
                  ),
                ),
              ),

              // Phone mockup
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.only(top: 12),
                child: Image.asset(
                  item.imagePath,
                  fit: BoxFit.contain,
                ),
              ),

              // Glow background matching Figma specs to prevent odd borders
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 237,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color(0xFFBFDAFD).withOpacity(0.0),
                        const Color(0xFFBFDAFD).withOpacity(0.5),
                        Colors.white,
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // ── Text content ─────────────────────────────────────────────────────
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: AppSpacing.xxl + AppSpacing.md),
                _OnboardingDescription(text: item.description),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Title Widget (RichText) ──────────────────────────────────────────────────

class _OnboardingTitle extends StatelessWidget {
  const _OnboardingTitle({required this.parts});

  final List<OnboardingTitleSpan> parts;

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: parts
            .map(
              (span) => TextSpan(
                text: span.text,
                style: TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 34,
                  fontVariations: const [FontVariation('wght', 800)],
                  color: span.color ?? AppColors.textPrimaryLight,
                  height: 1.25,
                  letterSpacing: -1,
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

// ─── Description Widget ───────────────────────────────────────────────────────

class _OnboardingDescription extends StatelessWidget {
  const _OnboardingDescription({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: AppTextTheme.satoshiBody(color: AppColors.textSecondaryLight),
    );
  }
}
