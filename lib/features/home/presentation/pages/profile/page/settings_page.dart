import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../core/constants/app_fonts.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/theme/app_theme.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.renttifyScaffold,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: AppSpacing.xl),
              _buildSectionTitle('Preferences'),
              const SizedBox(height: AppSpacing.sm),
              _buildSectionContainer(
                children: [
                  _buildSettingsItem(
                    iconPath: AppIcons.bell,
                    title: 'Notifications',
                    trailing: GestureDetector(
                      onTap: () {
                        setState(() {
                          _notificationsEnabled = !_notificationsEnabled;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 56.0, // Custom width
                        height: 26.0, // Custom height
                        padding: const EdgeInsets.all(5.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.0),
                          color: _notificationsEnabled
                              ? AppColors.renttifyBlue
                              : const Color(0xFFE5E7EB),
                        ),
                        child: AnimatedAlign(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeInOut,
                          alignment: _notificationsEnabled
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            width: 18.0,
                            height: 18.0,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 2,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  _buildDivider(),
                  _buildSettingsItem(
                    iconPath: AppIcons.news,
                    title: 'My Transactions History',
                    trailing: const Icon(
                      Icons.chevron_right_rounded,
                      color: Color(0xFF9CA3AF),
                      size: 20,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              _buildSectionTitle('Help And Support'),
              const SizedBox(height: AppSpacing.sm),
              _buildSectionContainer(
                children: [
                  _buildSettingsItem(
                    iconPath: AppIcons.bubbleChatQuestion,
                    title: 'FAQs',
                  ),
                  _buildDivider(),
                  _buildSettingsItem(
                    iconPath: AppIcons.customerService,
                    title: 'Contact Support',
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              _buildSectionTitle('Legal'),
              const SizedBox(height: AppSpacing.sm),
              _buildSectionContainer(
                children: [
                  _buildSettingsItem(
                    iconPath: AppIcons.securityLock,
                    title: 'Privacy Policy',
                  ),
                  _buildDivider(),
                  _buildSettingsItem(
                    iconPath: AppIcons.documentValidation,
                    title: 'Terms Of Service',
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              _buildSectionTitle('Account Management'),
              const SizedBox(height: AppSpacing.sm),
              _buildSectionContainer(
                children: [
                  _buildSettingsItem(
                    iconPath: AppIcons.loginSquare,
                    title: 'Log Out',
                    textColor: AppColors.renttifyBlue,
                    iconColor: AppColors.renttifyBlue,
                  ),
                  _buildDivider(),
                  _buildSettingsItem(
                    iconPath: AppIcons.delete,
                    title: 'Delete Account',
                    textColor: const Color(0xFFDC2626), // red
                    iconColor: const Color(0xFFDC2626), // red
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl + AppSpacing.xs),
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 60,
                      height: 1.2,
                      color: Colors.black.withValues(alpha: 0.3),
                      margin: const EdgeInsets.only(bottom: AppSpacing.md),
                    ),
                    Text(
                      'VERSION 1.0.42',
                      style: TextStyle(
                        fontFamily: AppFonts.satoshi,
                        fontSize: 15,
                        fontVariations: const [FontVariation('wght', 500)],
                        color: Colors.black.withValues(alpha: 0.2),
                        letterSpacing: 3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pop(),
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            AppIcons
                .circleArrowLeftSettings, // Use the new back icon for settings
            width: 30,
            height: 30,
            colorFilter: const ColorFilter.mode(
              AppColors.textPrimaryLight,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          const Text(
            'Settings',
            style: TextStyle(
              fontFamily: AppFonts.satoshi,
              fontSize: 23,
              fontVariations: [FontVariation('wght', 800)],
              color: AppColors.textSecondaryLight,
              letterSpacing: -1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 17,
        fontVariations: [FontVariation('wght', 800)],
        color: AppColors.textSecondaryLight,
        letterSpacing: -0.8,
      ),
    );
  }

  Widget _buildSectionContainer({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: const Color(0xff747684).withOpacity(0.1),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            spreadRadius: 0,
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildSettingsItem({
    required String iconPath,
    required String title,
    Color textColor = AppColors.textPrimaryLight,
    Color iconColor = AppColors.renttifyBlue,
    Widget? trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: 20,
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            iconPath,
            width: 24,
            height: 24,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontFamily: AppFonts.satoshi,
                fontSize: 17,
                fontVariations: const [FontVariation('wght', 600)],
                color: textColor,
                letterSpacing: -0.8,
              ),
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      thickness: 1,
      color: AppColors.borderLight,
    );
  }
}
