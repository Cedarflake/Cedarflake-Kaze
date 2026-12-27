import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_isolates/util/android_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('org.localsend.localsend_app/localsend');
  const uri = 'content://provider/document/file';
  const modified = '2026-02-01T02:00:00.000Z';
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('cancelling one upload stops only its pending opens, including a checked clipboard source', () async {
    final opens = <String, Completer<int>>{};
    final cancelled = <String>[];
    final ready = Completer<void>();
    messenger.setMockMethodCallHandler(channel, (call) async {
      final id = call.arguments['requestId'] as String;
      if (call.method == 'cancelFileDescriptor') {
        cancelled.add(id);
        opens[id]!.completeError(PlatformException(code: 'CANCELLED'));
        return null;
      }
      expect(call.method, 'getFileDescriptor');
      expect(call.arguments, {
        'uri': uri,
        'requestId': id,
        if (opens.length == 1) ...{'expectedSize': 9, 'expectedModified': modified},
      });
      expect(opens.containsKey(id), isFalse);
      final pending = opens[id] = Completer<int>();
      if (opens.length == 3) ready.complete();
      return pending.future;
    });

    final first = AndroidReadRequests();
    final second = AndroidReadRequests();
    final ordinary = getFileDescriptorAndroid(uri: uri, requests: first);
    final checked = getFileDescriptorAndroid(uri: uri, requests: first, expectedSize: 9, expectedModified: modified);
    final separate = getFileDescriptorAndroid(uri: uri, requests: second);
    final stopped = Future.wait([
      for (final open in [ordinary, checked]) expectLater(open, throwsA(isA<PlatformException>().having((e) => e.code, 'code', 'CANCELLED'))),
    ]);
    await ready.future;
    first
      ..cancel()
      ..cancel();
    await stopped;
    expect(cancelled, opens.keys.take(2));
    await expectLater(getFileDescriptorAndroid(uri: uri, requests: first), throwsStateError);
    opens.values.last.complete(42);
    expect(await separate, 42);
    second.cancel();
    expect(cancelled, hasLength(2));
  });

  test('a retry has a fresh request and a descriptor delivered before cancellation still reaches its consumer', () async {
    final calls = <MethodCall>[];
    final opened = Completer<int>();
    final ready = Completer<void>();
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      if (call.method == 'cancelFileDescriptor') return null;
      if (calls.length == 1) throw PlatformException(code: 'OPEN_FAILED');
      ready.complete();
      return opened.future;
    });

    final reads = AndroidReadRequests();
    Future<int> attempt() => getFileDescriptorAndroid(uri: uri, requests: reads, expectedSize: 9, expectedModified: modified);
    await expectLater(attempt(), throwsA(isA<PlatformException>()));
    final retry = attempt();
    await ready.future;
    opened.complete(43);
    reads.cancel();
    expect(await retry, 43);
    expect(calls.map((c) => c.method), ['getFileDescriptor', 'getFileDescriptor', 'cancelFileDescriptor']);
    final id = calls[1].arguments['requestId'];
    expect(id, isNot(calls.first.arguments['requestId']));
    expect(calls.last.arguments, {'requestId': id});
  });
}
