// Modified by Cedarflake for Kaze: coordinate startup and identify observations across restarts.
import 'dart:async';

import 'package:localsend_isolates/constants.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/discovery_event.dart';
import 'package:localsend_isolates/rust/api/discovery.dart';
import 'package:localsend_isolates/rust/api/model.dart' as rust_model;
import 'package:localsend_isolates/src/isolate/dto/discovery_config.dart';
import 'package:localsend_isolates/util/rust.dart';
import 'package:logging/logging.dart';

final _logger = Logger('Discovery');

typedef DiscoveryObservation = ({DiscoveryEvent event, int? restartId});

/// Owns the Rust discovery (`core/discovery`): the multicast sockets, the
/// register requests answering announcements, the subnet scans and the store
/// of devices all live on the Rust side. This service configures it from the
/// supplied configuration and maps every observation to a [DiscoveryEvent].
class DiscoveryService {
  DiscoveryService({
    required this._configuration,
    required this._runningChanges,
    this._open = _openDiscovery,
  });

  final DiscoveryConfig Function() _configuration;
  final Stream<bool> Function() _runningChanges;
  final Future<RsDiscovery> Function(DiscoveryConfig) _open;
  RsDiscovery? _discovery;
  Future<RsDiscovery>? _opening;
  bool _scanQueued = false;
  Completer<void> _retryCompleter = Completer();
  bool _listening = false;
  bool _stopping = false;

  /// Whether the current discovery was stopped by [restartListener], as
  /// opposed to stopping itself because the multicast sockets failed.
  bool _restartRequested = false;
  int? _restartId;

  /// Starts the discovery and emits its events on this one stream.
  ///
  /// A [DiscoveryDeviceEvent] carries a confirmed device whose state changed:
  /// answered announcements, scan results, devices fed in via
  /// [observeInbound] and outcomes reported via [reportOutbound].
  /// A [DiscoveryUnreachableEvent] carries a device that was only heard
  /// announcing itself and did not answer.
  Stream<DiscoveryObservation> startListener() {
    if (_stopping) return const Stream.empty();
    if (_listening) {
      _logger.info('Already listening to discovery');
      return const Stream.empty();
    }

    _listening = true;

    final events = StreamController<DiscoveryObservation>();
    unawaited(_runListener(events));
    return events.stream;
  }

  static Future<RsDiscovery> _openDiscovery(DiscoveryConfig state) => startDiscovery(
    group: state.multicastGroup,
    port: state.port,
    networkWhitelist: state.networkWhitelist,
    networkBlacklist: state.networkBlacklist,
    alias: state.alias,
    version: protocolVersion,
    deviceModel: state.deviceInfo.deviceModel,
    deviceType: state.deviceInfo.deviceType.toRust(),
    fingerprint: state.securityContext.certificateHash,
    protocol: state.protocol.toRust(),
    download: state.download,
    certPem: state.securityContext.certificate,
    privateKeyPem: state.securityContext.privateKey,
    timeoutMs: BigInt.from(state.discoveryTimeout),
  );

  Future<RsDiscovery> _bind(DiscoveryConfig state) async {
    final discovery = await _open(state);
    try {
      final multicastError = await discovery.multicastError();
      if (multicastError != null) {
        _logger.warning('Discovery runs without multicast (group: ${state.multicastGroup}, port: ${state.port}): $multicastError');
      }
      if (!_configuration().serverRunning) {
        await discovery.setAnswerAnnouncements(answer: false);
      }
      return discovery;
    } catch (_) {
      await discovery.stop();
      rethrow;
    }
  }

  // Scans arriving during a rebind await one future. Retire the old socket
  // before exposing a handle, even if the network changed while open failed.
  Future<RsDiscovery> _bindCurrent() async {
    while (!_stopping) {
      _restartRequested = false;
      final RsDiscovery discovery;
      try {
        discovery = await _bind(_configuration());
      } catch (_) {
        if (!_stopping && _restartRequested) continue;
        rethrow;
      }
      if (_stopping || !_restartRequested) return discovery;
      await discovery.stop();
    }
    throw StateError('Discovery stopped while binding');
  }

  Future<void> _runListener(StreamController<DiscoveryObservation> events) async {
    // Announcements are only answered while the server runs: the answer would
    // advertise an HTTP port that nobody listens on otherwise.
    final syncSubscription = _runningChanges().listen((running) {
      unawaited(_discovery?.setAnswerAnnouncements(answer: running));
    });

    while (!_stopping) {
      _scanQueued = false;
      final RsDiscovery discovery;
      final opening = _opening = _bindCurrent();
      try {
        discovery = await opening;
      } catch (e) {
        _opening = null;
        if (_stopping) break;
        _logger.warning('Could not start discovery (${e.runtimeType})');
        if (_restartRequested) continue;
        // Wait for the next restart request instead of hot-looping
        _retryCompleter = Completer();
        await _retryCompleter.future;
        continue;
      }

      _opening = null;
      if (_stopping) break;
      if (_restartRequested) {
        await discovery.stop();
        continue;
      }
      _discovery = discovery;
      // A queued scan already includes the announcement burst.
      if (!_scanQueued) unawaited(discovery.announce());

      await for (final event in discovery.listen()) {
        if (!_stopping && !_restartRequested && !events.isClosed) {
          events.add((event: event.toDiscoveryEvent(), restartId: _restartId));
        }
      }

      _discovery = null;
      if (_stopping) break;

      if (_restartRequested) {
        // The stream ended because [restartListener] stopped the discovery.
        _restartRequested = false;
      } else {
        // The stream ended because the multicast sockets failed permanently,
        // e.g. because iOS reclaimed them while the app was suspended.
        // The delay avoids hot-looping when binding keeps succeeding but the
        // sockets keep failing right away.
        _logger.warning('Discovery stopped unexpectedly (multicast sockets failed). Restarting discovery.');
        await Future<void>.delayed(const Duration(seconds: 1));
      }
    }
    await syncSubscription.cancel();
    await events.close();
  }

  /// Permanently stops discovery before this engine is retired. When an open is
  /// in flight, wait for its result so the native sockets can be released too.
  Future<void> stopListener() async {
    _stopping = true;
    if (!_retryCompleter.isCompleted) _retryCompleter.complete();
    var discovery = _discovery;
    if (discovery == null) {
      try {
        discovery = await _opening;
      } catch (_) {
        // A failed bind owns no live discovery instance.
      }
    }
    await discovery?.stop();
  }

  /// Restarts the discovery, e.g. after the port or the network settings changed.
  void restartListener({int? restartId}) {
    if (_stopping) return;
    // Repeated requests may share one socket rebind, but only the last
    // request can supply observations to the parent.
    _restartId = restartId;
    final discovery = _discovery;
    if (discovery != null || _opening != null) {
      if (_restartRequested) return;
      _restartRequested = true;
      if (discovery != null) unawaited(discovery.stop());
    } else if (!_retryCompleter.isCompleted) {
      // Starting failed previously; let [startListener] try again.
      _retryCompleter.complete();
    }
  }

  /// Sends an announcement which triggers a response on every LocalSend member of the network.
  Future<void> sendAnnouncement() async {
    final discovery = _discovery;
    if (discovery == null) {
      _logger.info('Discovery is not running, skipping announcement');
      return;
    }

    _logger.info('Announce via UDP');
    await discovery.announce();
  }

  /// Scans the subnet of [networkInterface] by probing every host over HTTP,
  /// for networks that do not carry multicast.
  /// Found devices arrive on the [startListener] stream; this method returns
  /// once the whole scan has finished.
  Future<void> scanSubnet({required String networkInterface, required int port, required bool https}) async {
    final discovery = _discovery;
    if (discovery == null) {
      _logger.info('Discovery is not running, skipping subnet scan');
      return;
    }

    await discovery.scanSubnet(
      interfaceIp: networkInterface,
      port: port,
      protocol: https ? rust_model.ProtocolType.https : rust_model.ProtocolType.http,
    );
  }

  /// Discovers devices in stages, cheapest first: announces this device and
  /// probes the known addresses of the favorites, then falls back to scanning
  /// the subnets of [networkInterfaces] when nothing was confirmed within the
  /// grace period.
  /// Found devices arrive on the [startListener] stream; this method returns
  /// once every stage has finished, including the whole announcement burst.
  Future<void> discoverStaged({
    required List<(String, int)> favorites,
    required List<String> networkInterfaces,
    required int port,
    required bool https,
    required Duration grace,
  }) async {
    // The isolate handles listener and scan messages concurrently. An unbound
    // socket during startup is not a completed scan with zero peers.
    final opening = _opening;
    if (opening != null) _scanQueued = true;
    final discovery = _discovery ?? await opening;
    if (discovery == null || _stopping || _restartRequested || !identical(_discovery, discovery)) {
      _logger.info('Discovery is not running, skipping staged discovery');
      return;
    }

    final protocol = https ? rust_model.ProtocolType.https : rust_model.ProtocolType.http;
    await discovery.discoverStaged(
      channels: [
        for (final (host, port) in favorites) RsDeviceChannel(host: host, port: port, protocol: protocol),
      ],
      interfaceIps: networkInterfaces,
      port: port,
      protocol: protocol,
      graceMs: BigInt.from(grace.inMilliseconds),
    );
  }

  /// The retained observations of a stored device, oldest first, including a
  /// device that was only heard announcing itself.
  /// An empty result means the active discovery has no observations for this
  /// fingerprint; an unavailable/replaced listener is an error, not emptiness.
  Future<List<DeviceLog>> deviceLogs(String fingerprint) async {
    final discovery = _discovery ?? await _opening;
    if (discovery == null || _stopping || _restartRequested || !identical(_discovery, discovery)) {
      throw StateError('Discovery is unavailable');
    }

    final logs = await discovery.deviceLogs(fingerprint: fingerprint);
    if (_stopping || _restartRequested || !identical(_discovery, discovery)) {
      throw StateError('Discovery changed while loading device logs');
    }
    return logs.map((log) => log.toDeviceLog()).toList();
  }

  /// Feeds a device that reached this device's HTTP server into the store,
  /// e.g. one that registered. Only the inbound direction of its address is
  /// confirmed: whether the device can be dialed back there is then tested by
  /// the discovery in the background.
  /// The device comes back on the [startListener] stream, and again with the
  /// outcome of that test.
  Future<void> observeInbound(Device device) async {
    final discovery = _discovery;
    final ip = device.ip;
    if (discovery == null || ip == null) {
      // A device lost here re-appears on its next register request, which the
      // announcement sent when the discovery (re)starts triggers by itself.
      _logger.info('Discovery stopped before inbound registration');
      return;
    }

    await discovery.observeInbound(device: device.toRsDiscoveredDevice(ip));
  }

  /// Records the outcome of a request the application itself sent to the
  /// stored device with the given [fingerprint] over [channel], e.g. a
  /// transfer: without an [error] the device was reached, with one (the
  /// reason, for display) it could not be reached at all.
  /// The device comes back on the [startListener] stream.
  ///
  /// Only report failures to reach the device, not requests that the device
  /// answered with an error.
  Future<void> reportOutbound(String fingerprint, HttpChannel channel, {String? error}) async {
    final discovery = _discovery;
    if (discovery == null) {
      _logger.info('Discovery stopped before outbound registration');
      return;
    }

    final known = await discovery.reportOutbound(fingerprint: fingerprint, channel: channel.toRsDeviceChannel(), error: error);
    if (!known) {
      _logger.info('Skipping outbound registration for an unknown device');
    }
  }
}
