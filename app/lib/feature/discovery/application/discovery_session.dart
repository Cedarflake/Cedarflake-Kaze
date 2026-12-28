import 'dart:async';

import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/discovery_event.dart';
import 'package:logging/logging.dart';

typedef FavoriteKey = ({String id, String fingerprint});

/// One subscription and one confirmation window per device list. The live
/// list remains with its owner while the optional name cache is written.
final class DiscoverySession {
  DiscoverySession({
    required this._listen,
    required this._register,
    required this._log,
    required this._favorite,
    required this._saveNames,
  });

  final Stream<DiscoveryEvent> Function() _listen;
  final void Function(Device) _register;
  final void Function(String) _log;
  final FavoriteDevice? Function(String) _favorite;
  final Future<void> Function(Map<FavoriteKey, String>) _saveNames;

  static final _logger = Logger('DiscoverySession');
  StreamIterator<DiscoveryEvent>? _events;
  Set<String>? _unconfirmed;
  final _pending = <FavoriteKey, String>{};
  Future<void>? _saving;
  bool _closed = false;

  bool get refreshing => _unconfirmed != null;

  Future<void> listen() async {
    if (_closed || _events != null) return;
    try {
      final events = _events = StreamIterator(
        _listen().handleError((Object error, StackTrace stack) {
          _logger.warning('Discovery event failed', error, stack);
        }),
      );
      while (await events.moveNext() && !_closed) {
        switch (events.current) {
          case DiscoveryDeviceEvent(:final device):
            _register(device);
            _log('[DISCOVER] ${device.alias} (${device.ip}, model: ${device.deviceModel})');
          case DiscoveryUnreachableEvent(:final device, :final error):
            _log('[UNREACHABLE] ${device.alias} (${device.ip}:${device.port}): $error');
        }
      }
      if (!_closed) await _saving;
    } catch (error, stack) {
      _logger.warning('Discovery listener stopped', error, stack);
    } finally {
      await _stopListening();
    }
  }

  Future<void> refresh(Iterable<String> known, Future<void> Function() scan, void Function(Set<String>) prune) async {
    if (_closed || refreshing) return;
    final pending = _unconfirmed = known.toSet();
    try {
      await scan();
      if (identical(_unconfirmed, pending) && pending.isNotEmpty) prune(pending);
    } finally {
      if (identical(_unconfirmed, pending)) _unconfirmed = null;
    }
  }

  void observed(Device device) {
    _unconfirmed?.remove(device.fingerprint);
    final saved = _favorite(device.fingerprint);
    if (saved == null || saved.fingerprint.trim().isEmpty) return;
    if (_saving == null && !saved.customAlias && saved.alias == device.alias) return;
    // A peer may rename itself again while a previous write is in flight.
    _pending[(id: saved.id, fingerprint: saved.fingerprint)] = device.alias;
    _saving ??= Future.microtask(_flush);
  }

  Future<void> _flush() async {
    try {
      while (_pending.isNotEmpty) {
        final changes = Map.of(_pending);
        _pending.clear();
        try {
          await _saveNames(changes);
        } catch (error, stack) {
          _logger.warning('Could not update saved device names', error, stack);
        }
      }
    } finally {
      _saving = null;
    }
  }

  void invalidate() {
    _unconfirmed = null;
    _pending.clear();
  }

  void dispose() {
    _closed = true;
    invalidate();
    unawaited(_stopListening());
  }

  Future<void> _stopListening() async {
    final events = _events;
    _events = null;
    try {
      await events?.cancel();
    } catch (error, stack) {
      _logger.warning('Could not stop discovery listener', error, stack);
    }
  }
}
