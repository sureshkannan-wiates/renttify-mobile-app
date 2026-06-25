import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upgrader/upgrader.dart';

part 'app_update_state.g.dart';

@riverpod
class AppUpdateProvider extends _$AppUpdateProvider {
  @override
  bool? build() {
    return null;
  }

  Future<bool> checkAppUpdate() async {
    final upgrader = Upgrader();
    await upgrader.initialize();
    return upgrader.isUpdateAvailable();
  }
}
