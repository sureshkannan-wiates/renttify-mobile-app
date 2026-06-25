import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/constants/text_constants.dart';
import '../../../../application/phone_auth_state.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../../../../core/router/app_router.dart';
import '../widgets/guest_login_button.dart';
import '../widgets/legal_footer_widget.dart';
import '../widgets/login_header_widget.dart';
import '../widgets/login_hero_section.dart';
import '../widgets/phone_input_widget.dart';
import '../widgets/send_otp_button.dart';
import '../widgets/social_login_row.dart';

/// Main login page for Renttify.
///
/// Handles two visual states driven by [PhoneAuthNotifier]:
/// • Default  — logo/version bar, marketing hero, phone field, Send OTP,
///              "or" divider + social icons, "Continue as Guest"
/// • Error    — centered logo, hero text, phone field (with error), Send OTP,
///              "Explore Now" secondary button, legal footer pinned to bottom.
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _phoneController = TextEditingController();
  final _phoneInputKey = GlobalKey();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Listen for successful OTP send → navigate to OTP page
    ref.listen(phoneAuthNotifierProvider, (previous, next) {
      if (previous?.isLoading == true &&
          !next.isLoading &&
          next.failure == null &&
          next.phoneNumber.isNotEmpty) {
        context.pushNamed(
          AppRoutes.otp,
          queryParameters: {
            'phone': next.phoneNumber,
            'dialCode': next.selectedCountry.dialCode,
            'flag': next.selectedCountry.flag,
          },
        );
      }
    });

    final state = ref.watch(phoneAuthNotifierProvider);
    final hasError = state.failure != null;

    // ── hasError state: full-screen layout with pinned legal footer ──────────
    if (hasError) {
      return _ErrorStateLayout(
        phoneInputKey: _phoneInputKey,
        phoneController: _phoneController,
        onSendOtp: _onSendOtp,
        onExploreNow: _onExploreNow,
        onTermsTap: _onTermsTap,
        onPrivacyTap: _onPrivacyTap,
      );
    }

    // ── Default state: scrollable hero layout ────────────────────────────────
    return Scaffold(
      backgroundColor: AppColors.renttifyScaffold,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ── Header ──────────────────────────────────────────────────────
              LoginHeaderWidget(
                showVersion: true,
                version: TextConstants.appVersion,
              ),

              // ── Hero section ─────────────────────────────────────────────────
              const LoginHeroSection(),

              // ── Phone number input ───────────────────────────────────────────
              Align(
                alignment: Alignment.centerLeft,
                child: PhoneInputWidget(key: _phoneInputKey, controller: _phoneController),
              ),

              const SizedBox(height: AppSpacing.lg),

              // ── Primary CTA ─────────────────────────────────────────────────
              SendOtpButton(onTap: _onSendOtp),

              const SizedBox(height: AppSpacing.md),

              // ── "or" + Social login ──────────────────────────────────────────
              SocialLoginRow(
                onGoogleTap: _onGoogleSignIn,
                onAppleTap: _onAppleSignIn,
              ),

              const SizedBox(height: AppSpacing.md),

              GuestLoginButton(onTap: _onContinueAsGuest),

              const SizedBox(height: AppSpacing.md),

              // ── Legal footer ─────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xxl + AppSpacing.xs),
                child: LegalFooterWidget(
                  onTermsTap: _onTermsTap,
                  onPrivacyTap: _onPrivacyTap,
                ),
              ),

              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }

  // ── Handlers ────────────────────────────────────────────────────────────────

  void _onSendOtp() {
    ref.read(phoneAuthNotifierProvider.notifier).sendOtp();
  }

  void _onGoogleSignIn() {
    // TODO: wire Google Sign-In via auth repository
  }

  void _onAppleSignIn() {
    // TODO: wire Apple Sign-In via auth repository
  }

  void _onContinueAsGuest() {
    // TODO: navigate to home/dashboard
  }

  void _onExploreNow() {
    // TODO: navigate to home/dashboard
  }

  void _onTermsTap() {
    // TODO: open Terms of Service web view
  }

  void _onPrivacyTap() {
    // TODO: open Privacy Policy web view
  }
}

// ─── Error state: Scaffold with legal footer pinned at the bottom ─────────────

class _ErrorStateLayout extends ConsumerWidget {
  const _ErrorStateLayout({
    required this.phoneInputKey,
    required this.phoneController,
    required this.onSendOtp,
    required this.onExploreNow,
    required this.onTermsTap,
    required this.onPrivacyTap,
  });

  final GlobalKey phoneInputKey;
  final TextEditingController phoneController;
  final VoidCallback onSendOtp;
  final VoidCallback onExploreNow;
  final VoidCallback onTermsTap;
  final VoidCallback onPrivacyTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.renttifyScaffold,
      // ── Legal footer pinned to bottom ──────────────────────────────────────
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xxl + AppSpacing.xs,
            AppSpacing.xs,
            AppSpacing.xxl + AppSpacing.xs,
            AppSpacing.md,
          ),
          child: LegalFooterWidget(
            onTermsTap: onTermsTap,
            onPrivacyTap: onPrivacyTap,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: AppSpacing.xl),

              // ── Logo ─────────────────────────────────────────────────────────
              Center(
                child: Image.asset(
                  AppImages.brandTextLogo,
                  width: 230,
                ),
              ),

              const SizedBox(height: AppSpacing.xxl),

              // ── Hero text ────────────────────────────────────────────────────
              const _ErrorStateLogoSection(),

              // ── Phone number input ───────────────────────────────────────────
              Align(
                alignment: Alignment.centerLeft,
                child: PhoneInputWidget(key: phoneInputKey, controller: phoneController),
              ),

              const SizedBox(height: AppSpacing.lg),

              // ── Send OTP (primary) ───────────────────────────────────────────
              SendOtpButton(onTap: onSendOtp),

              const SizedBox(height: AppSpacing.md),

              // ── Explore Now (secondary outlined) ─────────────────────────────
              SendOtpButton(
                onTap: onExploreNow,
                isSecondary: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Large centred hero text shown in the error/validation state ──────────────

class _ErrorStateLogoSection extends StatelessWidget {
  const _ErrorStateLogoSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: AppSpacing.xxl + AppSpacing.md),
        Text(
          TextConstants.loginHeroTitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Satoshi',
            fontSize: 34,
            fontVariations: const [FontVariation('wght', 800)],
            color: AppColors.textPrimaryLight,
            height: 1.25,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          TextConstants.loginHeroSubtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Satoshi',
            fontSize: 16,
            fontVariations: const [FontVariation('wght', 500)],
            color: AppColors.textTertiaryLight,
            height: 1.5,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }
}
