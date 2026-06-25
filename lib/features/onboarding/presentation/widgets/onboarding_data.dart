import 'package:flutter/material.dart';

import '../../../../../core/constants/app_images.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../application/onboarding_state.dart';

/// All onboarding slide data in order.
///
/// Uses [AppImages] constants — never inline path strings.
const List<OnboardingItem> kOnboardingItems = [
  // ── Page 1 ─────────────────────────────────────────────────────────────────
  OnboardingItem(
    imagePath: AppImages.onboarding1,
    titleParts: [
      OnboardingTitleSpan('Find '),
      OnboardingTitleSpan(
        'Reliable Human\nAssistance',
        color: AppColors.renttifyBlue,
      ),
      OnboardingTitleSpan(' Near You!'),
    ],
    description:
        'Connect with verified babysitters, caregivers, personal\nassistants, pet caretakers, and skilled helpers near you.',
  ),

  // ── Page 2 ─────────────────────────────────────────────────────────────────
  OnboardingItem(
    imagePath: AppImages.onboarding2,
    titleParts: [
      OnboardingTitleSpan('Find '),
      OnboardingTitleSpan('Trusted\nService', color: Color(0xFFFF7900)),
      OnboardingTitleSpan(' Experts'),
    ],
    description:
        'Browse verified professionals, compare\npackages and hire the best for your needs.',
  ),

  // ── Page 3 ─────────────────────────────────────────────────────────────────
  OnboardingItem(
    imagePath: AppImages.onboarding3,
    titleParts: [
      OnboardingTitleSpan('List, '),
      OnboardingTitleSpan('Rent &\nEarn', color: Color(0xFF008E3C)),
      OnboardingTitleSpan(' More'),
    ],
    description:
        'List your products or services, reach more\npeople and grow your income.',
  ),
];
