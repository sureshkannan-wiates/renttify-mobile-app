import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../l10n/app_localizations.dart';

part 'app_localization_service.g.dart';

class LocalizationService {
  LocalizationService(this.localizations);
  final AppLocalizations localizations;

  String get appTitle => localizations.appTitle;
  String get welcomeMessage => localizations.welcomeMessage;
  String get networkError => localizations.networkError;
  String get unableToConnect => localizations.unableToConnect;
  String get retry => localizations.retry;
}

@Riverpod(keepAlive: true)
LocalizationService localizationService(Ref ref) {
  throw UnimplementedError(
    'Must override localizationServiceProvider in the widget tree with a context-based instance',
  );
}
