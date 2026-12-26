import 'dart:async';

import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:logging/logging.dart';

typedef CheckAddress = Future<bool> Function(String fingerprint, HttpChannel address);

/// Recheck only peers already in the visible LAN list. A full discovery scan
/// has its own confirmation window and never competes with a presence round.
class PeerPresence {
  PeerPresence({
    required this.devices,
    required this.scanning,
    required this.favorite,
    required this.check,
    required this.update,
  });

  final Map<String, Device> Function() devices;
  final bool Function() scanning;
  final FavoriteDevice? Function(String fingerprint) favorite;
  final CheckAddress check;
  final void Function(Device expected, Device? replacement) update;

  static const interval = Duration(seconds: 5);
  static const retryDelay = Duration(milliseconds: 1250);
  static const _parallelism = 3;
  static final _logger = Logger('PeerPresence');

  final _pending = <String>{};
  Timer? _timer;
  int _offset = 0;
  bool _busy = false;
  bool _visible = false;

  void setVisible(bool value) {
    if (_visible == value) return;
    _visible = value;
    if (value) {
      if (devices().isNotEmpty) _schedule(immediate: true);
    } else {
      invalidate();
    }
  }

  void invalidate() {
    _pending.clear();
    _timer?.cancel();
    _timer = null;
    _offset = 0;
  }

  // A fresh registration wins even if every field of the device is unchanged.
  void observed(String fingerprint) {
    _pending.remove(fingerprint);
    _schedule();
  }

  void _schedule({bool immediate = false}) {
    if (!_visible || _timer != null) return;
    _timer = Timer.periodic(interval, (_) => unawaited(_round()));
    if (immediate) unawaited(_round());
  }

  Future<void> _round() async {
    if (_busy || scanning()) return;
    final peers = devices().values;
    if (peers.isEmpty) {
      invalidate();
      return;
    }
    _busy = true;
    try {
      _offset %= peers.length;
      final batch = peers.skip(_offset).followedBy(peers.take(_offset)).take(_parallelism).toList(growable: false);
      _offset = (_offset + batch.length) % peers.length;
      await Future.wait(batch.map(_checkPeer));
    } finally {
      _busy = false;
      _pending.clear();
    }
  }

  Future<void> _checkPeer(Device peer) async {
    final id = peer.fingerprint;
    final host = peer.ip;
    if (host == null || host.isEmpty || id.trim().isEmpty || peer.port <= 0) return;
    _pending.add(id);
    bool current() => _pending.contains(id) && !scanning() && identical(devices()[id], peer);
    final primary = HttpChannel(host: host, port: peer.port, https: peer.https);
    try {
      if (await check(id, primary) || !current()) return;
      await Future<void>.delayed(retryDelay);
      if (!current()) return;
      if (await check(id, primary) || !current()) return;
      final saved = favorite(id);
      final alternatives = [
        if (saved != null && peer.https) HttpChannel(host: saved.ip, port: saved.port, https: true),
        ...peer.channels.whereType<HttpChannel>(),
      ];
      final seen = {(host, peer.port)};
      for (final address in alternatives) {
        if (address.https != peer.https || address.host.isEmpty || !seen.add((address.host, address.port))) continue;
        final reached = await check(id, address);
        if (!current()) return;
        if (reached) {
          final channels = [
            address.copyWith(outbound: ChannelOutbound.reachable),
            for (final channel in peer.channels)
              if (channel is! HttpChannel || channel.host != address.host || channel.port != address.port) channel,
          ];
          update(peer, peer.copyWith(ip: address.host, port: address.port, channels: channels));
          return;
        }
        if (seen.length >= 3) break;
      }
      if (current()) update(peer, null);
    } catch (error) {
      // A local adapter or lifecycle failure is not evidence that the peer left.
      _logger.fine('Could not check device availability', error);
    }
  }
}
