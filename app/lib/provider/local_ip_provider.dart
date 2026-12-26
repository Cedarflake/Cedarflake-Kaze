// Modified by Cedarflake for Kaze: avoid location-sensitive WLAN queries on Windows.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:localsend_app/model/state/network_state.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/util/native/network_environment.dart';
import 'package:logging/logging.dart';
import 'package:refena_flutter/refena_flutter.dart';

export 'package:localsend_app/util/native/network_environment.dart' show rankInterfaceAddresses, rankIpAddresses;

final _logger = Logger('NetworkInfo');

final localIpProvider = ReduxProvider<LocalIpService, NetworkState>((ref) {
  return LocalIpService(
    ref.notifier(settingsProvider),
    onNetworkChanged: () {
      ref.redux(nearbyDevicesProvider).dispatch(InvalidateNetworkDevices());
      ref.read(discoveryTransportProvider).restart();
    },
  );
});

class LocalIpService extends ReduxNotifier<NetworkState> {
  LocalIpService(SettingsService settingsService, {void Function()? onNetworkChanged})
    : this.withSources(
        changes: networkConnectivityChanges,
        lookup: () => loadLocalIpAddresses(
          whitelist: settingsService.state.networkWhitelist,
          blacklist: settingsService.state.networkBlacklist,
        ),
        onNetworkChanged: onNetworkChanged,
      );

  LocalIpService.withSources({required this._changes, required this._lookup, this._onNetworkChanged});

  final Stream<void> Function() _changes;
  final Future<List<String>> Function() _lookup;
  final void Function()? _onNetworkChanged;
  StreamSubscription<void>? _subscription;
  Future<NetworkState>? _refresh;
  bool _dirty = false;

  @override
  NetworkState init() => const NetworkState(localIps: [], initialized: false);

  @override
  get initialAction => InitLocalIpAction();

  void _watch(void Function() refresh) {
    if (kIsWeb || disposed || _subscription != null) return;
    _subscription = _changes().listen(
      (_) {
        if (!disposed) refresh();
      },
      onError: (Object error) => _logger.warning('Network monitoring unavailable (${error.runtimeType})'),
      onDone: () => _subscription = null,
    );
  }

  // Multiple host notifications can describe a single interface change.
  // Keep one lookup in flight and discard its result if a newer signal arrived.
  Future<NetworkState> _readLatest() async {
    while (!disposed) {
      _dirty = false;
      final List<String> addresses;
      try {
        addresses = await _lookup().timeout(const Duration(seconds: 5));
      } catch (error) {
        if (_dirty) continue;
        _logger.warning('Could not refresh local addresses (${error.runtimeType})');
        return state;
      }
      if (disposed) break;
      if (_dirty) continue;
      if (state.initialized && listEquals(state.localIps, addresses)) return state;
      if (state.initialized && !setEquals(state.localIps.toSet(), addresses.toSet())) {
        try {
          _onNetworkChanged?.call();
        } catch (error) {
          _logger.warning('Discovery could not rebind (${error.runtimeType})');
        }
      }
      return NetworkState(localIps: List.unmodifiable(addresses), initialized: true);
    }
    return state;
  }

  Future<NetworkState> _fetch() {
    final pending = _refresh;
    if (pending != null) {
      _dirty = true;
      return pending;
    }
    return _refresh = _readLatest().whenComplete(() => _refresh = null);
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    _subscription = null;
    super.dispose();
  }
}

class InitLocalIpAction extends ReduxAction<LocalIpService, NetworkState> {
  @override
  NetworkState reduce() {
    notifier._watch(_refresh);
    return state;
  }

  void _refresh() => unawaited(dispatchAsync(FetchLocalIpAction()));

  @override
  void after() => _refresh();
}

class FetchLocalIpAction extends AsyncReduxAction<LocalIpService, NetworkState> {
  @override
  Future<NetworkState> reduce() => notifier._fetch();
}
