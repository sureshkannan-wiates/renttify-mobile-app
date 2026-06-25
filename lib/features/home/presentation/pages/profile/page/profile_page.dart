import 'package:flutter/material.dart';

import '../../../../../../core/theme/app_theme.dart';
import '../widgets/my_listings_section.dart';
import '../widgets/profile_header.dart';
import '../widgets/quick_actions_section.dart';
import '../widgets/stats_grid.dart';
import '../widgets/my_profile_section.dart';

/// The Profile page displaying user information, listing statistics,
/// quick action buttons, active listings, and user profile snippet.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.renttifyScaffold,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                SizedBox(height: AppSpacing.md),
                ProfileHeader(),
                SizedBox(height: AppSpacing.xl),
                StatsGrid(),
                SizedBox(height: AppSpacing.md),
                QuickActionsSection(),
                SizedBox(height: AppSpacing.lg),
                MyListingsSection(),
                SizedBox(height: AppSpacing.lg),
                MyProfileSection(),
                SizedBox(height: AppSpacing.xxl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
