import 'package:flutter/services.dart' as services;

enum Flavor {
  dev,
  staging,
  prod,
}

class F {
  F._();

  static Flavor? _appFlavor;

  static Flavor get appFlavor {
    if (_appFlavor == null) {
      final nativeFlavor = _getNativeFlavor();
      _appFlavor = _parseFlavor(nativeFlavor) ?? Flavor.dev;
    }
    return _appFlavor!;
  }

  static set appFlavor(Flavor flavor) {
    if (_appFlavor != null) {
      throw StateError('appFlavor has already been initialized');
    }
    _appFlavor = flavor;
  }

  static String? _getNativeFlavor() {
    try {
      return services.appFlavor;
    } catch (_) {
      return null;
    }
  }

  static Flavor? _parseFlavor(String? name) {
    if (name == null) return null;
    switch (name.toLowerCase()) {
      case 'dev':
      case 'development':
        return Flavor.dev;
      case 'staging':
        return Flavor.staging;
      case 'prod':
      case 'production':
        return Flavor.prod;
      default:
        return null;
    }
  }

  static String get name => appFlavor.name;

  static String get title {
    switch (appFlavor) {
      case Flavor.dev:
        return 'Renttify (Dev)';
      case Flavor.staging:
        return 'Renttify (Staging)';
      case Flavor.prod:
        return 'Renttify';
    }
  }

  static bool get isDev => appFlavor == Flavor.dev;
  static bool get isStaging => appFlavor == Flavor.staging;
  static bool get isProd => appFlavor == Flavor.prod;
}
