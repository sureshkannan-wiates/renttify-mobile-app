import 'package:flutter/material.dart';
import '../../../../common/widgets/renttify_button.dart';

/// The primary CTA button used on onboarding screens.
///
/// Shows "Next →" on intermediate pages and "Get Started →" on the last page.
/// Delegates rendering entirely to [RenttifyButton].
class OnboardingButton extends StatelessWidget {
  const OnboardingButton({
    key,
    required this.label,
    required this.onTap,
  }) : super(key: key);

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return RenttifyButton(
      buttonKey: const Key('onboarding_cta_button'),
      label: label,
      onTap: onTap,
      showArrow: true,
    );
  }
}

