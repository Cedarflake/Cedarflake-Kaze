// Modified by Cedarflake for Kaze: exercise platform and network selection boundaries.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:refena_flutter/refena_flutter.dart';

void main() {
  test('network refresh ignores superseded reads and each application releases only its own subscription', () async {
    final signals = StreamController<void>.broadcast(sync: true);
    final reads = <Completer<List<String>>>[];
    var restarts = 0;
    final ref = RefenaContainer(
      overrides: [
        localIpProvider.overrideWithNotifier(
          (_) => LocalIpService.withSources(
            changes: () => signals.stream,
            lookup: () {
              final read = Completer<List<String>>();
              reads.add(read);
              return read.future;
            },
            onNetworkChanged: () => restarts++,
          ),
        ),
      ],
    );
    final other = StreamController<void>.broadcast();
    final second = RefenaContainer(
      overrides: [
        localIpProvider.overrideWithNotifier(
          (_) => LocalIpService.withSources(
            changes: () => other.stream,
            lookup: () async => ['10.0.0.3'],
          ),
        ),
      ],
    );
    addTearDown(signals.close);
    addTearDown(other.close);
    ref.read(localIpProvider);
    second.read(localIpProvider);
    await Future<void>.delayed(Duration.zero);
    expect(signals.hasListener && other.hasListener, isTrue);
    reads.single.complete(['10.0.0.2']);
    await Future<void>.delayed(Duration.zero);

    signals.add(null);
    await Future<void>.delayed(Duration.zero);
    signals.add(null);
    signals.add(null);
    await Future<void>.delayed(Duration.zero);
    expect(reads, hasLength(2));
    reads.last.complete([]);
    await Future<void>.delayed(Duration.zero);
    expect(reads, hasLength(3));
    expect(ref.read(localIpProvider).localIps, ['10.0.0.2']);
    expect(restarts, 0);
    reads.last.complete(['192.168.1.7']);
    await Future<void>.delayed(Duration.zero);
    expect(ref.read(localIpProvider).localIps, ['192.168.1.7']);
    expect(restarts, 1);

    ref.redux(localIpProvider).dispatch(InitLocalIpAction());
    await Future<void>.delayed(Duration.zero);
    reads.last.complete(['192.168.1.7']);
    await Future<void>.delayed(Duration.zero);
    expect(restarts, 1);
    signals.add(null);
    await Future<void>.delayed(Duration.zero);
    ref.disposeContainer();
    reads.last.complete(['192.168.2.9']);
    await Future<void>.delayed(Duration.zero);
    expect(restarts, 1);
    expect(signals.hasListener, isFalse);
    expect(other.hasListener, isTrue);
    second.disposeContainer();
    expect(other.hasListener, isFalse);
  });

  test('Windows ranks adapters without requesting access to the current Wi-Fi connection', () async {
    var calls = 0;
    final addresses = await rankInterfaceAddresses(
      ['172.22.112.1', '192.168.1.24'],
      platform: TargetPlatform.windows,
      filtered: false,
      lookupWifi: () async {
        calls++;
        return '172.22.112.1';
      },
    );
    expect(calls, 0);
    expect(addresses, ['192.168.1.24', '172.22.112.1']);
  });

  test('a mobile Wi-Fi hint can prioritize an allowed address but cannot bypass an interface filter', () async {
    Future<List<String>> resolve(List<String> addresses, {bool filtered = true}) => rankInterfaceAddresses(
      addresses,
      platform: TargetPlatform.android,
      filtered: filtered,
      lookupWifi: () async => '192.168.1.24',
    );
    expect(await resolve(['10.0.0.2', '192.168.1.24']), ['192.168.1.24', '10.0.0.2']);
    expect(await resolve(['10.0.0.2']), ['10.0.0.2']);
    expect(await resolve([]), isEmpty);
    expect(await resolve([], filtered: false), ['192.168.1.24']);
  });

  group('rankIpAddresses', () {
    test('should only sort list if no primary', () {
      expect(rankIpAddresses(['123.456', '222.1', '321.222'], null), ['123.456', '321.222', '222.1']);
    });

    test('should only take primary', () {
      expect(rankIpAddresses([], '123.123'), ['123.123']);
    });

    test('should sort primary first', () {
      expect(rankIpAddresses(['123.456', '222.1', '321.222'], '123.123'), ['123.123', '123.456', '321.222', '222.1']);
    });

    test('should sort primary first and remove duplicates', () {
      expect(rankIpAddresses(['123.456', '123.123', '222.1', '222.1', '321.222'], '123.123'), ['123.123', '123.456', '321.222', '222.1']);
    });
  });
}
