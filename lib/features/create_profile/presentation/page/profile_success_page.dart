import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/status_page_widget.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/constants/text_constants.dart';
import '../../../../core/router/app_router.dart';

/// Page showing profile completion success.
/// Shows up between profile creation and location permission flow.
class ProfileSuccessPage extends StatelessWidget {
  const ProfileSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StatusPageWidget(
      imagePath: AppImages.profileSuccessful,
      title: TextConstants.profileCompletedTitle,
      subtitle: TextConstants.profileCompletedSubtitle,
      buttonLabel: TextConstants.startExploring,
      buttonKey: const Key('profile_success_explore_button'),
      onButtonTap: () {
        // Navigate to the next step: Allow Location Access Page
        context.goNamed(AppRoutes.allowLocation);
      },
    );
  }
}
