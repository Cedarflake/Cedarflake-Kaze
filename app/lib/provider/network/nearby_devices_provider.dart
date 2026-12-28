// Modified by Cedarflake for Kaze: end the scanning state on errors too.
import 'dart:async';

import 'package:collection/collection.dart';
import 'package:localsend_app/feature/discovery/application/discovery_session.dart';
import 'package:localsend_app/feature/discovery/application/peer_presence.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/model/state/nearby_devices_state.dart';
import 'package:localsend_app/model/transport/discovery_transport.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/logging/discovery_logs_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Owns the live LAN and signaling lists. Saved peers are managed separately.
final nearbyDevicesProvider = ReduxProvider<NearbyDevicesService, NearbyDevicesState>((ref) {
  return NearbyDevicesService(
    discovery: ref.read(discoveryTransportProvider),
    favoriteService: ref.notifier(favoritesProvider),
    discoveryLogs: ref.notifier(discoveryLoggerProvider),
  );
});

class NearbyDevicesService extends ReduxNotifier<NearbyDevicesState> {
  final DiscoveryTransport _discovery;
  final FavoritesService _favoriteService;
  final DiscoveryLogger _discoveryLogger;
  late final _session = DiscoverySession(
    listen: _discovery.listen,
    register: (device) => redux.dispatch(RegisterDeviceAction(device)),
    log: _discoveryLogger.addLog,
    favorite: _favorite,
    saveNames: (names) => _favoriteService.redux.dispatchAsync(RefreshFavoriteNames(names)),
  );

  FavoriteDevice? _favorite(String id) => _favoriteService.state.firstWhereOrNull((device) => device.fingerprint == id);
  PeerPresence? _presence;
  bool _visible = true;
  int _networkGeneration = 0;

  /// A manual registration can finish after discovery has switched networks.
  bool Function() captureNetwork() {
    final generation = _networkGeneration;
    return () => !disposed && generation == _networkGeneration;
  }

  NearbyDevicesService({
    required this._discovery,
    required this._favoriteService,
    required DiscoveryLogger discoveryLogs,
  }) : _discoveryLogger = discoveryLogs;

  void monitorPeers(CheckAddress check) {
    _presence ??= PeerPresence(
      devices: () => state.devices,
      scanning: () => _session.refreshing || state.runningFavoriteScan || state.runningIps.isNotEmpty,
      favorite: _favorite,
      check: check,
      update: (peer, replacement) => redux.dispatch(_UpdatePresence(peer, replacement)),
    );
    _presence!.setVisible(_visible);
  }

  void setVisible(bool visible) {
    _visible = visible;
    _presence?.setVisible(visible);
  }

  @override
  void dispose() {
    setVisible(false);
    _session.dispose();
    super.dispose();
  }

  @override
  NearbyDevicesState init() => const NearbyDevicesState(
    runningFavoriteScan: false,
    runningIps: {},
    devices: {},
    signalingDevices: {},
  );
}

/// Starts the discovery (which binds the UDP port) and registers every
/// confirmed device: answered announcements, scan results and devices fed in
/// via [DiscoveryTransport.observeInbound] all arrive on this one stream.
///
/// A device that was only heard announcing itself and did not answer is not
/// registered: nothing about it is verified, so it only shows up in the
/// discovery logs.
///
/// This should run forever as long as the app is running.
class StartDiscoveryListener extends AsyncReduxAction<NearbyDevicesService, NearbyDevicesState> {
  @override
  Future<NearbyDevicesState> reduce() async {
    await notifier._session.listen();
    return state;
  }
}

/// Discard addresses from a former network. Active sessions keep their
/// own targets and remembered recipients still require a live fingerprint.
class InvalidateNetworkDevices extends ReduxAction<NearbyDevicesService, NearbyDevicesState> {
  @override
  NearbyDevicesState reduce() {
    notifier._networkGeneration++;
    notifier._session.invalidate();
    notifier._presence?.invalidate();
    return state.copyWith(devices: {});
  }
}

/// Keep the last result visible until discovery finishes. Confirmations arrive
/// independently on the listener, including peers whose details did not change.
class RefreshDevicesAction extends AsyncReduxAction<NearbyDevicesService, NearbyDevicesState> {
  RefreshDevicesAction(this.scan);

  final AsyncGlobalAction scan;

  @override
  Future<NearbyDevicesState> reduce() async {
    if (state.runningFavoriteScan || state.runningIps.isNotEmpty) {
      await Future<void>.value();
      return state;
    }
    await notifier._session.refresh(
      state.devices.keys,
      () => notifier.global.dispatchAsync(scan),
      (missing) => dispatch(_RemoveUnconfirmed(missing)),
    );
    return state;
  }
}

class _RemoveUnconfirmed extends ReduxAction<NearbyDevicesService, NearbyDevicesState> {
  _RemoveUnconfirmed(this.missing);
  final Set<String> missing;

  @override
  NearbyDevicesState reduce() => state.copyWith(devices: {...state.devices}..removeWhere((id, _) => missing.contains(id)));
}

/// Registers a device in the state.
/// It will override any existing device with the same fingerprint: the
/// incoming device is the merged store state, so it already carries every
/// address the device was confirmed on.
class RegisterDeviceAction extends ReduxAction<NearbyDevicesService, NearbyDevicesState> {
  final Device device;

  RegisterDeviceAction(this.device);

  @override
  bool get trackOrigin => false;

  @override
  NearbyDevicesState reduce() {
    assert(device.ip?.isNotEmpty ?? false, 'IP must not be empty');
    notifier._session.observed(device);
    notifier._presence?.observed(device.fingerprint);
    return state.copyWith(devices: {...state.devices, device.fingerprint: device});
  }
}

class _UpdatePresence extends ReduxAction<NearbyDevicesService, NearbyDevicesState> {
  _UpdatePresence(this.peer, this.replacement);

  final Device peer;
  final Device? replacement;

  @override
  NearbyDevicesState reduce() {
    if (!identical(state.devices[peer.fingerprint], peer)) return state;
    final devices = {...state.devices};
    if (replacement case final next?) {
      devices[peer.fingerprint] = next;
    } else {
      devices.remove(peer.fingerprint);
    }
    return state.copyWith(devices: devices);
  }
}

/// Registers a new device found via signaling.
class RegisterSignalingDeviceAction extends ReduxAction<NearbyDevicesService, NearbyDevicesState> {
  final Device device;

  RegisterSignalingDeviceAction(this.device);

  @override
  NearbyDevicesState reduce() {
    final Set<Device> existingDevices = state.signalingDevices[device.fingerprint]?.toSet() ?? {};
    final existingDevice = existingDevices.firstWhereOrNull((e) => e.signalingId == device.signalingId);
    if (existingDevice != null) {
      existingDevices.remove(existingDevice);
    }
    existingDevices.add(device);

    return state.copyWith(
      signalingDevices: {
        ...state.signalingDevices,
        device.fingerprint: existingDevices,
      },
    );
  }
}

class UnregisterSignalingDeviceAction extends ReduxAction<NearbyDevicesService, NearbyDevicesState> {
  final String signalingId;

  UnregisterSignalingDeviceAction(this.signalingId);

  @override
  NearbyDevicesState reduce() {
    return state.copyWith(
      signalingDevices: {
        for (final entry in state.signalingDevices.entries) entry.key: entry.value.where((e) => e.signalingId != signalingId).toSet(),
      },
    );
  }
}

/// It does not really "scan".
/// It just sends an announcement which will cause a response on every other LocalSend member of the network.
class StartMulticastScan extends ReduxAction<NearbyDevicesService, NearbyDevicesState> {
  @override
  NearbyDevicesState reduce() {
    notifier._discovery.announce();
    return state;
  }
}

/// Scans one particular subnet with traditional HTTP/TCP discovery.
/// This method awaits until the scan is finished.
class StartLegacyScan extends AsyncReduxAction<NearbyDevicesService, NearbyDevicesState> {
  final int port;
  final String localIp;
  final bool https;

  StartLegacyScan({
    required this.port,
    required this.localIp,
    required this.https,
  });

  @override
  Future<NearbyDevicesState> reduce() async {
    if (state.runningIps.contains(localIp)) {
      // already running for the same localIp
      await Future.microtask(() {});
      return state;
    }

    dispatch(_SetRunningIpsAction({...state.runningIps, localIp}));

    // The found devices arrive on the [StartDiscoveryListener] stream;
    // this stream only signals when the scan is finished.
    try {
      await notifier._discovery.scanSubnet(networkInterface: localIp, port: port, https: https);
    } finally {
      dispatch(_SetRunningIpsAction({...state.runningIps}..remove(localIp)));
    }
    return state;
  }
}

/// Discovers devices in stages, cheapest first: multicast announcement and
/// favorite probes right away, a subnet scan of [interfaces] only when
/// nothing was confirmed within the grace period.
/// This method awaits until every stage is finished.
class StartStagedScan extends AsyncReduxAction<NearbyDevicesService, NearbyDevicesState> {
  final List<FavoriteDevice> favorites;
  final List<String> interfaces;
  final int port;
  final bool https;
  final Duration grace;

  StartStagedScan({
    required this.favorites,
    required this.interfaces,
    required this.port,
    required this.https,
    required this.grace,
  });

  @override
  Future<NearbyDevicesState> reduce() async {
    dispatch(_SetRunningFavoriteScanAction(true));

    // The found devices arrive on the [StartDiscoveryListener] stream;
    // this stream only signals when every stage has finished.
    try {
      await notifier._discovery.scanStaged(
        favorites: favorites.map((e) => (e.ip, e.port)).toList(),
        networkInterfaces: interfaces,
        port: port,
        https: https,
        grace: grace,
      );
    } finally {
      dispatch(_SetRunningFavoriteScanAction(false));
    }
    return state;
  }
}

class _SetRunningIpsAction extends ReduxAction<NearbyDevicesService, NearbyDevicesState> {
  final Set<String> runningIps;

  _SetRunningIpsAction(this.runningIps);

  @override
  NearbyDevicesState reduce() {
    return state.copyWith(
      runningIps: runningIps,
    );
  }
}

class _SetRunningFavoriteScanAction extends ReduxAction<NearbyDevicesService, NearbyDevicesState> {
  final bool running;

  _SetRunningFavoriteScanAction(this.running);

  @override
  NearbyDevicesState reduce() {
    return state.copyWith(
      runningFavoriteScan: running,
    );
  }
}
