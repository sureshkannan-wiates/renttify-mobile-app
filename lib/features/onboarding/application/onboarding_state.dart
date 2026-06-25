import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/storage/preference_service.dart';

part 'onboarding_state.g.dart';

// ─── Preference key ───────────────────────────────────────────────────────────

class OnboardingKeys {
  OnboardingKeys._();
  static const String onboardingCompleted = 'key_onboarding_completed';
}

// ─── Data model ───────────────────────────────────────────────────────────────

/// A single onboarding slide's content.
class OnboardingItem {
  const OnboardingItem({
    required this.imagePath,
    required this.titleParts,
    required this.description,
  });

  /// The asset path for the main phone-mockup image.
  final String imagePath;

  /// The title broken into [OnboardingTitleSpan] segments for RichText
  /// with per-word accent colours.
  final List<OnboardingTitleSpan> titleParts;

  /// The body description shown below the image.
  final String description;
}

/// A segment of the onboarding title with an optional accent colour.
class OnboardingTitleSpan {
  const OnboardingTitleSpan(this.text, {this.color});
  final String text;

  /// null → uses the default dark title colour.
  final Color? color;
}

// ─── Notifier ─────────────────────────────────────────────────────────────────

@Riverpod(keepAlive: true)
class OnboardingNotifier extends _$OnboardingNotifier {
  @override
  int build() => 0; // current page index

  void nextPage() {
    state = state + 1;
  }

  void goToPage(int index) {
    state = index;
  }

  Future<void> completeOnboarding() async {
    final prefs = ref.read(preferenceServiceProvider);
    await prefs.setValue<bool>(OnboardingKeys.onboardingCompleted, true);
  }
}
