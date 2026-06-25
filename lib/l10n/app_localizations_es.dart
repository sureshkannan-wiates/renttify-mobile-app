// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Renttify';

  @override
  String get welcomeMessage =>
      '¡Bienvenido a Renttify, su socio de alquiler moderno!';

  @override
  String get networkError => 'Error de Red';

  @override
  String get unableToConnect =>
      'No se puede conectar. Compruebe su conexión a Internet e inténtelo de nuevo.';

  @override
  String get retry => 'Reintentar';
}
