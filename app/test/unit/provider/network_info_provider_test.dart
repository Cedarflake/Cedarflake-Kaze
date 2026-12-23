// Modified by Cedarflake for Kaze: exercise platform and network selection boundaries.
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';

void main() {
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
