import 'package:flutter/material.dart';

import '../../../../core/constants/app_images.dart';

/// Header logo for the Create Profile page.
class ProfilePageHeader extends StatelessWidget {
  const ProfilePageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppImages.brandTextLogo,
      height: 32,
    );
  }
}
