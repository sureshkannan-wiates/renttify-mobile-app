import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upgrader/upgrader.dart';

import '../../../../../core/constants/app_images.dart';
import '../../../../../core/router/app_router.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../application/app_version_state.dart';
import '../../application/splash_state.dart';
import '../../../auth/application/auth_state.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  Widget build(BuildContext context) {
    ref.listen(splashStateProvider, _onSplashStateChanged);

    return ref.watch(splashStateProvider).when(
          data: (data) => const _SplashWidget(),
          error: (error, stackTrace) => const _SplashWidget(),
          loading: () => const _SplashWidget(),
        );
  }

  void _onSplashStateChanged(
    AsyncValue<SplashState>? previous,
    AsyncValue<SplashState> next,
  ) {
    if (next.value == SplashState.underMaintenance) {
      context.go(AppRoutes.maintenancePath);
    } else if (next.value == SplashState.onboardingRequired) {
      context.go('${AppRoutes.updatePath}?next=${AppRoutes.onboardingPath}');
    } else if (next.value == SplashState.completed) {
      final isLoggedIn = ref.read(authStateProvider).value != null;
      if (isLoggedIn) {
        context.go('${AppRoutes.updatePath}?next=${AppRoutes.homePath}');
      } else {
        context.go('${AppRoutes.updatePath}?next=${AppRoutes.loginPath}');
      }
    }
  }
}

// ─── Main Splash Widget ───────────────────────────────────────────────────────

class _SplashWidget extends ConsumerWidget {
  const _SplashWidget();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: UpgradeAlert(
        showIgnore: false,
        upgrader: Upgrader(
          durationUntilAlertAgain: Durations.extralong4,
          debugLogging: true,
        ),
        onLater: () {
          context.go(AppRoutes.loginPath);
          return true;
        },
        child: Stack(
          children: [
            // ── City skyline anchored to the bottom ──────────────────────────
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Image.asset(
                AppImages.splashBackground,
                fit: BoxFit.fitWidth,
              ),
            ),

            // ── Centred logo ─────────────────────────────────────────────────
            Column(
              children: [
                const Spacer(),
                Center(
                  child: Image.asset(
                    AppImages.brandTextLogo,
                    width: 220,
                  ),
                ),
                const Spacer(),
                // Push below the skyline image — leave breathing room
                const SizedBox(height: 280),
              ],
            ),

            // ── Version label anchored bottom-centre ─────────────────────────
            Positioned(
              left: 0,
              right: 0,
              bottom: AppSpacing.lg,
              child: const _VersionWidget(),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Version Label ────────────────────────────────────────────────────────────

class _VersionWidget extends ConsumerWidget {
  const _VersionWidget();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(appVersionStateProvider).when(
          data: (version) => Text(
            'v$version',
            textAlign: TextAlign.center,
            style: AppTextTheme.satoshiLabel(
              color: AppColors.textSecondaryLight,
            ),
          ),
          loading: () => const SizedBox.shrink(),
          error: (_, __) => const SizedBox.shrink(),
        );
  }
}
