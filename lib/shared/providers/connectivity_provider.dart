import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Represents the current connectivity state of the device.
enum ConnectivityStatus {
  /// Device is connected to a network (Wi-Fi, mobile, ethernet, etc.).
  connected,

  /// Device has no network connection.
  disconnected,
}

/// Provides the [Connectivity] instance.
final connectivityProvider = Provider<Connectivity>((ref) {
  return Connectivity();
});

/// Streams the current [ConnectivityStatus].
///
/// Emits [ConnectivityStatus.connected] when any network interface is
/// available and [ConnectivityStatus.disconnected] when none is.
final connectivityStatusProvider =
    StreamProvider<ConnectivityStatus>((ref) {
  final connectivity = ref.watch(connectivityProvider);

  ConnectivityStatus _mapResults(List<ConnectivityResult> results) {
    if (results.contains(ConnectivityResult.none) || results.isEmpty) {
      return ConnectivityStatus.disconnected;
    }
    return ConnectivityStatus.connected;
  }

  return connectivity.onConnectivityChanged.map(_mapResults);
});

/// Convenience provider that returns `true` when the device is online.
///
/// Defaults to `true` when the status has not yet been determined so the
/// UI does not flash an offline banner on startup.
final isOnlineProvider = Provider<bool>((ref) {
  final status = ref.watch(connectivityStatusProvider);
  return status.whenOrNull(data: (s) => s == ConnectivityStatus.connected) ??
      true;
});
