import 'package:collection/collection.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_isolates/model/device.dart';

/// Favorites keep their saved order. Discovery supplies availability,
/// never a synthetic Device built from an old address.
class FavoriteGroups {
  FavoriteGroups(List<FavoriteDevice> saved, Iterable<Device> nearby) {
    final byId = {
      for (final peer in nearby)
        if (peer.fingerprint.trim().isNotEmpty && peer.ip != null) peer.fingerprint: peer,
    };
    final matched = Set<Device>.identity();
    for (final entry in saved) {
      final peer = byId.remove(entry.fingerprint);
      favorites.add((saved: entry, live: peer));
      if (peer != null) matched.add(peer);
    }
    others.addAll(nearby.where((device) => !matched.contains(device)));
  }

  final favorites = <({FavoriteDevice saved, Device? live})>[];
  final others = <Device>[];
  List<Device> get available => [for (final row in favorites) ?row.live, ...others];
  List<FavoriteDevice> get unavailable => [
    for (final row in favorites)
      if (row.live == null) row.saved,
  ];
}

int? parseDevicePort(String input) {
  final port = int.tryParse(input.trim(), radix: 10);
  return port != null && port > 0 && port <= 65535 ? port : null;
}

String deviceAddress(String ip, int port, int defaultPort) => port == defaultPort || port <= 0
    ? ip
    : ip.contains(':')
    ? '[$ip]:$port'
    : '$ip:$port';

extension FavoriteDevicesExt on Iterable<FavoriteDevice> {
  /// Returns the favorite device with the given [device] or null if not found.
  /// A device without fingerprint (e.g. an anonymous sender) is never a favorite.
  FavoriteDevice? findDevice(Device device) {
    if (device.fingerprint.isEmpty) {
      return null;
    }
    return firstWhereOrNull((e) => e.fingerprint == device.fingerprint);
  }

  /// Returns true if the list contains the given [device].
  bool containsDevice(Device device) {
    return findDevice(device) != null;
  }
}
