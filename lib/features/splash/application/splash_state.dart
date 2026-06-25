import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/config/app_config_provider.dart';
import '../../../core/storage/preference_service.dart';
import '../../auth/application/auth_state.dart';
import '../../onboarding/application/onboarding_state.dart';
import '../splash_constants.dart';
import 'app_update_state.dart';

part 'splash_state.g.dart';

enum SplashState {
  waiting,
  completed,
  onboardingRequired,
  updateAvailable,
  underMaintenance,
}

@riverpod
FutureOr<SplashState> splashState(Ref ref) async {
  // Check config for maintenance mode
  final config = await ref.read(appConfigProvider.future);
  if (config.underMaintenance) {
    return SplashState.underMaintenance;
  }

  final isUpdateAvailable =
      await ref.read(appUpdateProviderProvider.notifier).checkAppUpdate();

  // Await silent login to complete
  await ref.read(authStateProvider.future);

  await Future.delayed(kSplashScreenDuration);

  if (isUpdateAvailable) {
    return SplashState.updateAvailable;
  }

  // Check if onboarding has already been completed
  final prefs = ref.read(preferenceServiceProvider);
  final onboardingDone =
      (await prefs.getValue<bool>(OnboardingKeys.onboardingCompleted)) ?? false;

  if (!onboardingDone) {
    return SplashState.onboardingRequired;
  }

  return SplashState.completed;
}
