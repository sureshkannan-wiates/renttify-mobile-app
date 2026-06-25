import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:renttify/core/constants/app_images.dart';

import '../../../../../../common/widgets/renttify_button.dart';
import '../../../../application/otp_state.dart';
import '../../../../../../core/constants/text_constants.dart';
import '../../../../../../core/router/app_router.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../login/widgets/login_header_widget.dart';
import '../widgets/otp_input_widget.dart';
import '../widgets/resend_otp_widget.dart';

/// OTP verification page.
/// Receives [phone], [dialCode], and [flag] via GoRouter query parameters.
class OtpPage extends ConsumerWidget {
  const OtpPage({
    super.key,
    required this.phone,
    required this.dialCode,
    required this.flag,
  });

  final String phone;
  final String dialCode;
  final String flag;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(otpNotifierProvider);

    // ── Navigate to Create Profile on successful verification ───────────────
    ref.listen(otpNotifierProvider, (prev, next) {
      if (prev?.isVerified == false && next.isVerified) {
        context.pushNamed(
          AppRoutes.createProfile,
          queryParameters: {
            'phone': phone,
            'dialCode': dialCode,
          },
        );
      }
    });

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.renttifyScaffold,
        resizeToAvoidBottomInset: true,
        // ── Pinned Verify button at the bottom ──────────────────────────────────
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.xs,
              AppSpacing.md,
              AppSpacing.md,
            ),
            child: RenttifyButton(
              buttonKey: const Key('verify_otp_button'),
              label: TextConstants.otpVerify,
              onTap: () => ref.read(otpNotifierProvider.notifier).verifyOtp(
                    phoneNumber: phone,
                    countryCode: dialCode,
                  ),
              isLoading: state.isLoading,
              isEnabled: state.isOtpComplete,
              showArrow: false,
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
                // ── Header ──────────────────────────────────────────────────────
                LoginHeaderWidget(
                  showVersion: true,
                  version: TextConstants.appVersion,
                ),

                // ── Hero section ────────────────────────────────────────────────
                const _OtpHeroSection(),

                const SizedBox(height: AppSpacing.xl),

                // ── Verify Title ────────────────────────────────────────────────
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    TextConstants.otpTitle,
                    style: TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 20,
                      fontVariations: const [FontVariation('wght', 800)],
                      color: AppColors.textPrimaryLight,
                      letterSpacing: -0.6,
                    ),
                  ),
                ),

                const SizedBox(height: AppSpacing.xs),

                // ── Subtitle ───────────────────────────────────────────
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    TextConstants.otpSubtitlePrefix,
                    style: TextStyle(
                      fontFamily: 'Satoshi',
                      fontSize: 16,
                      fontVariations: const [FontVariation('wght', 600)],
                      color: AppColors.textSecondaryLight,
                      letterSpacing: -0.4,
                    ),
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),

                // ── OTP boxes ─────────────────────────────────────────────────
                const OtpInputWidget(),

                const SizedBox(height: AppSpacing.lg),

                // ── Resend countdown ──────────────────────────────────────────
                ResendOtpWidget(phone: phone, dialCode: dialCode),

                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Private sub-widgets ──────────────────────────────────────────────────────

class _OtpHeroSection extends StatelessWidget {
  const _OtpHeroSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: AppSpacing.md),
        // Headline
        RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            children: [
              TextSpan(
                text: 'Explore. Rent.\nGet Things ',
                style: TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 33,
                  fontVariations: [FontVariation('wght', 800)],
                  color: AppColors.textPrimaryLight,
                  height: 1.25,
                  letterSpacing: -1,
                ),
              ),
              TextSpan(
                text: 'Done.',
                style: TextStyle(
                  fontFamily: 'Satoshi',
                  fontSize: 33,
                  fontVariations: [FontVariation('wght', 800)],
                  color: AppColors.renttifyBlue,
                  height: 1.25,
                  letterSpacing: -1,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        // Subtitle
        const Text(
          'Explore products, services, and verified providers\nacross your city.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Satoshi',
            fontSize: 16,
            fontVariations: [FontVariation('wght', 600)],
            color: AppColors.textTertiaryLight,
            height: 1.5,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        // Hero Image
        Image.asset(
          AppImages.otpHeroImage,
          fit: BoxFit.contain,
          height: 240,
          errorBuilder: (_, __, ___) => const SizedBox(height: 240),
        ),
      ],
    );
  }
}
