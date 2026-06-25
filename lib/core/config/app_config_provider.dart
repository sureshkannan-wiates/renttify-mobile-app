import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_config_provider.g.dart';

/// A mock configuration API response model.
class AppConfig {
  final bool underMaintenance;

  const AppConfig({
    required this.underMaintenance,
  });
}

/// A provider that fetches the app's configuration.
/// Currently mocked to simulate the under_maintenance flag.
@riverpod
FutureOr<AppConfig> appConfig(Ref ref) async {
  // Simulate network delay
  await Future.delayed(const Duration(milliseconds: 500));

  // Set to true to test the maintenance screen flow
  return const AppConfig(underMaintenance: false);
}
