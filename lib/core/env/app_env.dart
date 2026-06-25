import '../../flavors.dart';
import 'env_dev.dart';
import 'env_prod.dart';
import 'env_staging.dart';

/// Unified accessor for environment variables.
///
/// Automatically selects the correct [EnvDev], [EnvStaging], or [EnvProd]
/// based on the current [F.appFlavor].
class AppEnv {
  AppEnv._();

  /// The API base URL for the current flavor.
  static String get baseUrl {
    switch (F.appFlavor) {
      case Flavor.dev:
        return EnvDev.baseUrl;
      case Flavor.staging:
        return EnvStaging.baseUrl;
      case Flavor.prod:
        return EnvProd.baseUrl;
    }
  }

  /// The API key for the current flavor.
  static String get apiKey {
    switch (F.appFlavor) {
      case Flavor.dev:
        return EnvDev.apiKey;
      case Flavor.staging:
        return EnvStaging.apiKey;
      case Flavor.prod:
        return EnvProd.apiKey;
    }
  }
}
