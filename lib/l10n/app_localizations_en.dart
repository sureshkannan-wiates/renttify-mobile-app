// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Renttify';

  @override
  String get welcomeMessage =>
      'Welcome to Renttify, your modern renting partner!';

  @override
  String get networkError => 'Network Error';

  @override
  String get unableToConnect =>
      'Unable to connect. Please check your internet connection and try again.';

  @override
  String get retry => 'Retry';
}
