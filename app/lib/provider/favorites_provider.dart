// Modified by Cedarflake for Kaze: keep local names independent of favorite status.
import 'dart:async';

import 'package:localsend_app/feature/discovery/application/discovery_session.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Names are display-only. They must never enroll a device in automatic reception.
final deviceNicknamesProvider = NotifierProvider<DeviceNicknames, Map<String, String>>((ref) => DeviceNicknames());

class DeviceNicknames extends Notifier<Map<String, String>> {
  @override
  Map<String, String> init() => ref.read(persistenceProvider).getDeviceNicknames();

  Future<void> rename(String fingerprint, String value) async {
    if (fingerprint.isEmpty) return;
    final name = value.trim();
    if ((state[fingerprint] ?? '') == name) return;
    final names = {...state};
    if (name.isEmpty) {
      names.remove(fingerprint);
    } else {
      names[fingerprint] = name;
    }
    await ref.read(persistenceProvider).setDeviceNicknames(names);
    state = Map.unmodifiable(names);
  }
}

/// This provider stores the list of favorite devices.
/// It automatically saves the list to the device's storage.
final favoritesProvider = ReduxProvider<FavoritesService, List<FavoriteDevice>>((ref) {
  return FavoritesService(ref.read(persistenceProvider));
});

class FavoritesService extends ReduxNotifier<List<FavoriteDevice>> {
  final PersistenceService _persistence;
  Future<void> _pending = Future.value();

  FavoritesService(this._persistence);

  @override
  List<FavoriteDevice> init() => _distinctFavorites(_persistence.getFavorites());
}

List<FavoriteDevice> _distinctFavorites(Iterable<FavoriteDevice> entries) {
  // Earlier versions could append a second ID. Keep the first entry, as the picker did.
  final seen = <String>{};
  return List<FavoriteDevice>.unmodifiable(entries.where((entry) => entry.fingerprint.trim().isEmpty || seen.add(entry.fingerprint)));
}

/// A discovery refresh must not write an old snapshot back after an unfavorite.
sealed class _FavoriteMutation extends AsyncReduxAction<FavoritesService, List<FavoriteDevice>> {
  final _done = Completer<void>();

  @override
  Future<void> before() {
    final previous = notifier._pending;
    notifier._pending = _done.future;
    return previous;
  }

  @override
  void after() => _done.complete();

  Future<List<FavoriteDevice>> _persist(Iterable<FavoriteDevice> entries) async {
    final updated = _distinctFavorites(entries);
    await notifier._persistence.setFavorites(updated);
    return updated;
  }
}

/// Adds a favorite device.
class AddFavoriteAction extends _FavoriteMutation {
  final FavoriteDevice device;

  AddFavoriteAction(this.device);

  @override
  Future<List<FavoriteDevice>> reduce() async {
    if (device.fingerprint.trim().isEmpty || state.any((entry) => entry.fingerprint == device.fingerprint)) return state;
    return _persist([...state, device]);
  }
}

/// Re-read stored addresses after previous mutations. Never restore a
/// removed favorite or apply the name to a newly saved identity.
class RefreshFavoriteNames extends _FavoriteMutation {
  RefreshFavoriteNames(this.names);

  final Map<FavoriteKey, String> names;

  @override
  Future<List<FavoriteDevice>> reduce() async {
    List<FavoriteDevice>? updated;
    for (final (index, item) in state.indexed) {
      final name = names[(id: item.id, fingerprint: item.fingerprint)];
      if (name == null || (name == item.alias && !item.customAlias)) continue;
      (updated ??= [...state])[index] = item.copyWith(alias: name, customAlias: false);
    }
    if (updated == null) return state;
    return _persist(updated);
  }
}

/// Updates a favorite device.
class UpdateFavoriteAction extends _FavoriteMutation {
  final FavoriteDevice device;
  final FavoriteDevice? _original;

  UpdateFavoriteAction(this.device) : _original = null;

  UpdateFavoriteAction.address(FavoriteDevice original, {required String ip, required int port})
    : _original = original,
      device = original.copyWith(ip: ip, port: port);

  @override
  Future<List<FavoriteDevice>> reduce() async {
    final index = state.indexWhere((entry) => entry.id == device.id && entry.fingerprint == device.fingerprint);
    final original = _original;
    if (original == null) {
      if (index == -1) return state;
      return _persist([...state]..[index] = device);
    }
    if (index == -1) throw StateError('Favorite no longer exists');
    final current = state[index];
    if (current.ip == device.ip && current.port == device.port) return state;
    if (current.ip != original.ip || current.port != original.port) throw StateError('Favorite address changed');
    // Discovery may have updated the reported name while this edit was queued.
    return _persist([...state]..[index] = current.copyWith(ip: device.ip, port: device.port));
  }
}

/// Removes a favorite device.
class RemoveFavoriteAction extends _FavoriteMutation {
  final String deviceFingerprint;
  final String? deviceId;

  RemoveFavoriteAction({
    required this.deviceFingerprint,
    this.deviceId,
  });

  @override
  Future<List<FavoriteDevice>> reduce() async {
    final anonymous = deviceFingerprint.trim().isEmpty;
    if (anonymous && deviceId == null) return state;
    if (!state.any((entry) => entry.fingerprint == deviceFingerprint && (deviceId == null || entry.id == deviceId))) return state;
    return _persist(state.where((entry) => entry.fingerprint != deviceFingerprint || (anonymous && entry.id != deviceId)));
  }
}
