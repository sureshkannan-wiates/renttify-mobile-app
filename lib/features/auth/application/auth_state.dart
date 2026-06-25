import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/storage/preference_service.dart';
import '../../../core/storage/secure_storage_service.dart';
import '../../../core/network/rest_client.dart'; // for authTokenStateProvider
import '../data/data_source/auth_data_source_impl.dart';
import '../domain/model/user.dart';

part 'auth_state.g.dart';

@Riverpod(keepAlive: true)
class AuthState extends _$AuthState {
  @override
  FutureOr<User?> build() {
    return silentLogin();
  }

  Future<User?> silentLogin() async {
    final prefs = ref.read(preferenceServiceProvider);
    final userJson = await prefs.getValue<String>('key_user');
    if (userJson != null) {
      try {
        final user = User.fromJson(userJson);
        // Synchronously update the in-memory token provider for interceptor
        ref.read(authTokenStateProvider.notifier).state = user.jwtToken;
        return user;
      } catch (_) {
        await clearUserFromPreference();
      }
    }
    return null;
  }

  Future<void> onLoginSuccess(User user) async {
    state = AsyncValue.data(user);
    await saveUserToPreference(user);
  }

  Future<void> saveUserToPreference(User user) async {
    final prefs = ref.read(preferenceServiceProvider);
    final secureStorage = ref.read(secureStorageServiceProvider);

    await prefs.setValue('key_user', user.toJson());
    await secureStorage.write(SecureStorageKeys.accessToken, user.jwtToken);
    
    // Update in-memory token cache
    ref.read(authTokenStateProvider.notifier).state = user.jwtToken;
  }

  Future<void> clearUserFromPreference() async {
    final prefs = ref.read(preferenceServiceProvider);
    final secureStorage = ref.read(secureStorageServiceProvider);

    await prefs.clear('key_user');
    await secureStorage.delete(SecureStorageKeys.accessToken);

    // Clear in-memory token cache
    ref.read(authTokenStateProvider.notifier).state = null;
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    await ref.read(authDataSourceProvider).logout();
    await clearUserFromPreference();
    state = const AsyncValue.data(null);
  }

  Future<void> deleteAccount() async {
    state = const AsyncValue.loading();
    await ref.read(authDataSourceProvider).deleteAccount();
    await clearUserFromPreference();
    state = const AsyncValue.data(null);
  }
}
