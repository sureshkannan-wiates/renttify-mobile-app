import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/connectivity/network_connectivity.dart';

part 'no_connection_state.g.dart';

@Riverpod(keepAlive: true)
class NoConnectionState extends _$NoConnectionState {
  @override
  VoidCallback? build() {
    return null;
  }

  /// Sets the action callback to run when retrying connection success.
  void setRetryAction(VoidCallback? action) {
    state = action;
  }

  /// Checks the current internet connection status.
  Future<bool> checkInternetConnection() async {
    return NetworkConnectivity.isConnected();
  }
}
