import 'package:connectivity_plus/connectivity_plus.dart';
import '../util/logger.dart';

/// Provides network connectivity helpers using [connectivity_plus].
class NetworkConnectivity {
  NetworkConnectivity._();

  /// Returns `true` if the device currently has an active network connection.
  static Future<bool> isConnected() async {
    try {
      final results = await Connectivity().checkConnectivity();
      return !results.contains(ConnectivityResult.none);
    } catch (e, s) {
      LogUtil.error('NetworkConnectivity', 'isConnected check failed: $e\n$s');
      return false;
    }
  }

  /// Returns a stream of connectivity status updates.
  static Stream<bool> get statusStream {
    return Connectivity()
        .onConnectivityChanged
        .map((results) => !results.contains(ConnectivityResult.none));
  }
}
