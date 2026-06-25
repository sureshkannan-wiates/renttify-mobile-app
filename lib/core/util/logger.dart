import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

final LogUtil _instance = LogUtil._();

class LogUtil {
  LogUtil._();

  final Logger _logger = Logger('App');

  static void log(String title, Object? value) {
    _instance._logger.fine('[$title] $value');
  }

  static void info(String title, Object? value) {
    _instance._logger.info('[$title] $value');
  }

  static void warning(String title, Object? value) {
    _instance._logger.warning('[$title] $value');
  }

  static void error(String title, Object? value) {
    _instance._logger.severe('[$title] $value');
  }

  static void init() {
    Logger.root.level = Level.ALL;
    Logger.root.onRecord.listen((record) {
      if (kDebugMode) {
        // ignore: avoid_print
        print('${record.level.name}: ${record.time}: ${record.message}');
      }
    });
  }
}
