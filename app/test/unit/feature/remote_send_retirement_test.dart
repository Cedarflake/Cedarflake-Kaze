import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/transfer/application/remote_send_retirement.dart';
import 'package:localsend_isolates/model/device.dart';

Device peer(String fingerprint, {String ip = '127.0.0.1'}) => Device.empty.copyWith(
  fingerprint: fingerprint,
  ip: ip,
  port: 53317,
  https: true,
);

void main() {
  test('retiring a local owner releases only acknowledged cancellations, including late acknowledgements', () async {
    final target = peer('p');
    final gate = Completer<void>();
    var attempts = 0;
    final control = RemoteSendRetirement(
      timeout: const Duration(seconds: 2),
      cancelRemote: (_, id) async {
        attempts++;
        if (id == 'late') await gate.future;
        if (id == 'unanswered') throw StateError('offline');
      },
    );
    Future<bool> cancel(String id) => control.retire(localId: 'local-$id', peer: target, remoteId: id);
    expect(await cancel('live'), isTrue);
    expect(await cancel('live'), isTrue);
    expect(attempts, 1);
    expect(control.acknowledgedCount, 1);
    final waiting = cancel('late');
    control.release('local-late', 'late');
    gate.complete();
    expect(await waiting, isTrue);
    expect(control.acknowledgedCount, 1);
    control.release('local-live', 'live');
    expect(await control.retire(localId: 'gone', peer: target, remoteId: 'orphan', detached: true), isTrue);
    expect(control.acknowledgedCount, 0);
    expect(await cancel('unanswered'), isFalse);
    control.release('local-unanswered', 'unanswered');
    expect(await control.beginPrepareWhenReady('new', target), isFalse);
    expect(control.acknowledgedCount, 0);
  });

  test('old canceled prepare deadline fails closed, later exact retirement allows new work', () async {
    final old = peer('a');
    final gate = Completer<void>();
    final canceled = <(Device, String)>[];
    final retirement = RemoteSendRetirement(
      timeout: const Duration(milliseconds: 25),
      cancelRemote: (device, remote) async {
        canceled.add((device, remote));
        await gate.future;
      },
    );
    expect(retirement.beginPrepareWhenReady('A', old), isNull);
    retirement.abandonPrepare('A');
    expect(await retirement.beginPrepareWhenReady('B', old), isFalse);
    expect(canceled, isEmpty); // unknown remote ID must never become a guessed cancellation
    final cancel = retirement.retire(localId: 'A', peer: old, remoteId: 'remote-a');
    retirement.finishPrepare('A');
    final next = retirement.beginPrepareWhenReady('C', peer('a', ip: '127.0.0.2'));
    expect(next, isNotNull);
    expect(canceled, [(old, 'remote-a')]); // original pin/endpoint, not the new discovery address
    gate.complete();
    expect(await cancel, isTrue);
    expect(await next, isTrue);
    retirement.finishPrepare('C');
  });

  test('cancel response timeout retains exact retirement; a late old ACK cannot authorize another peer or generation', () async {
    final original = peer('a');
    final late = Completer<void>();
    var requests = 0;
    final retirement = RemoteSendRetirement(
      timeout: const Duration(milliseconds: 25),
      cancelRemote: (device, remote) async {
        expect(device, original);
        expect(remote, 'remote-a');
        requests++;
        if (requests == 1) await late.future;
      },
    );
    final first = retirement.retire(localId: 'A', peer: original, remoteId: 'remote-a');
    final blocked = retirement.beginPrepareWhenReady('B', original);
    expect(retirement.beginPrepareWhenReady('unrelated', peer('b')), isNull);
    retirement.finishPrepare('unrelated');
    expect(await first, isFalse);
    expect(await blocked, isFalse);
    late.complete();
    await Future<void>.delayed(Duration.zero);
    final later = retirement.beginPrepareWhenReady('C', original);
    expect(later, isNotNull); // old timeout is not a reliable ACK
    expect(await later, isTrue);
    expect(requests, 2);
    retirement.finishPrepare('C');
  });

  test('a failed retirement may retry at a new endpoint only when both peers use the same TLS pin', () async {
    final original = peer('same-pin');
    final moved = peer('same-pin', ip: '127.0.0.2');
    final requests = <(Device, String)>[];
    final retirement = RemoteSendRetirement(
      timeout: const Duration(seconds: 1),
      cancelRemote: (selected, remote) async {
        requests.add((selected, remote));
        if (selected.ip == original.ip) throw StateError('synthetic old endpoint offline');
      },
    );
    expect(await retirement.retire(localId: 'A', peer: original, remoteId: 'exact-a'), isFalse);
    expect(await retirement.beginPrepareWhenReady('B', moved), isTrue);
    expect(requests, [(original, 'exact-a'), (moved, 'exact-a')]);
    retirement.finishPrepare('B');
  });

  test('address migration joins an in-flight old cancellation before exact retry at the verified endpoint', () async {
    final original = peer('same-pin');
    final moved = peer('same-pin', ip: '127.0.0.2');
    final oldGate = Completer<void>();
    final requests = <(Device, String)>[];
    final retirement = RemoteSendRetirement(
      timeout: const Duration(seconds: 1),
      cancelRemote: (selected, remote) async {
        requests.add((selected, remote));
        if (selected.ip == original.ip) await oldGate.future;
      },
    );
    final old = retirement.retire(localId: 'A', peer: original, remoteId: 'exact-a');
    final next = retirement.beginPrepareWhenReady('B', moved);
    expect(requests, [(original, 'exact-a')]);
    oldGate.completeError(StateError('old endpoint retired without acknowledgement'));
    expect(await old, isFalse);
    expect(await next, isTrue);
    expect(requests, [(original, 'exact-a'), (moved, 'exact-a')]);
    retirement.finishPrepare('B');
  });
  test('plaintext identity claims and a downgrade cannot rebind an exact cancellation', () async {
    for (final (originalHttps, movedHttps) in [(true, false), (false, false), (false, true)]) {
      final original = peer('claim').copyWith(https: originalHttps);
      final moved = peer('claim', ip: '127.0.0.2').copyWith(https: movedHttps);
      final requests = <Device>[];
      final retirement = RemoteSendRetirement(
        timeout: const Duration(seconds: 1),
        cancelRemote: (selected, id) async {
          expect(id, 'exact-a');
          requests.add(selected);
          throw StateError('no verified acknowledgement');
        },
      );
      expect(await retirement.retire(localId: 'A', peer: original, remoteId: 'exact-a'), isFalse);
      expect(await retirement.beginPrepareWhenReady('B', moved), isFalse);
      expect(requests, [original, original]);
      expect(retirement.beginPrepareWhenReady('different', peer('another-pin', ip: '127.0.0.2')), isNull);
      retirement.finishPrepare('different');
    }
  });
  test('newly abandoned prepare is included before new lease; unrelated active lease never blocks', () async {
    final target = peer('a');
    final gateA = Completer<void>();
    final gateB = Completer<void>();
    final retire = RemoteSendRetirement(
      timeout: const Duration(seconds: 1),
      cancelRemote: (_, remote) => remote == 'remote-a' ? gateA.future : gateB.future,
    );
    expect(retire.beginPrepareWhenReady('A', target), isNull);
    expect(retire.beginPrepareWhenReady('B', target), isNull);
    retire.abandonPrepare('A');
    final next = retire.beginPrepareWhenReady('C', target)!;
    var claimed = false;
    unawaited(next.then((result) => claimed = result));
    final a = retire.retire(localId: 'A', peer: target, remoteId: 'remote-a');
    retire.finishPrepare('A');
    retire.abandonPrepare('B');
    gateA.complete();
    await a;
    await Future<void>.delayed(Duration.zero);
    expect(claimed, isFalse);
    final b = retire.retire(localId: 'B', peer: target, remoteId: 'remote-b');
    retire.finishPrepare('B');
    await Future<void>.delayed(Duration.zero);
    expect(claimed, isFalse);
    gateB.complete();
    await b;
    expect(await next, isTrue);
    retire.finishPrepare('C');
  });
}
