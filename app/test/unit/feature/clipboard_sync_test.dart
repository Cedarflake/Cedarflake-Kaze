import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/clipboard/application/clipboard_retention.dart';
import 'package:localsend_app/feature/clipboard/application/clipboard_sync.dart';
import 'package:localsend_app/model/clipboard_host.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/cross_file_message.dart';
import 'package:localsend_app/model/share/android_channel.dart';
import 'package:localsend_app/provider/clipboard_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/util/native/clipboard_host.dart';
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:mockito/mockito.dart' show any, when;
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

class _Host extends Fake implements ClipboardHost {
  final first = Completer<void>();
  final calls = <String>[];
  final checked = Completer<void>();
  int releases = 0;

  @override
  Future<void Function()> holdFiles(Map<String, String> receipts) async {
    await checked.future;
    return () => releases++;
  }

  @override
  Future<void> writeFiles(List<String> paths) async {
    calls.addAll(paths);
    throw StateError('system clipboard busy');
  }

  @override
  bool get supportsFiles => true;
  @override
  Future<void> writeText(String text) async {
    calls.add(text);
    if (calls.length == 1) await first.future;
  }

  @override
  Future<bool> stillReadable(CrossFile file) async => false;
}

void main() {
  test('materialized Android streams keep the provider timestamp and validate their own local copy', () async {
    final directory = await Directory.systemTemp.createTemp('kaze-clip-stat-');
    final copy = File('${directory.path}/share-test.tmp');
    addTearDown(() async {
      if (await copy.exists()) await copy.delete();
      await directory.delete();
    });
    await copy.writeAsString('abc');
    const original = '2025-02-03T13:00:00Z';
    final info = FileInfo(name: 'note.txt', uri: copy.path, size: 3, lastModified: original);
    final source = (await CrossFileConverters.convertFileInfo(info)).copyWith(fromClipboard: true);
    final host = NativeClipboardHost();
    expect(source.lastModified, original);
    expect(await host.stillReadable(source), isTrue);
    await copy.writeAsString('xyz');
    await copy.setLastModified(DateTime.utc(2024));
    expect(await host.stillReadable(source), isFalse);
  });

  test('failed revocation blocks writes immediately and stays visible until saved', () async {
    final storage = MockPersistenceService();
    when(storage.getClipboardPeers()).thenReturn({'known'});
    final first = Completer<void>();
    when(storage.setClipboardPeers(any)).thenAnswer((_) => first.future);
    final host = _Host();
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(storage), clipboardHostProvider.overrideWithValue(host)]);
    addTearDown(ref.disposeContainer);
    final control = ref.notifier(clipboardPeersProvider);
    final saving = control.setEnabled('known', false);
    expect(await control.sync.text('known', 'ignored'), ClipboardDelivery.skipped);
    first.completeError(StateError('storage unavailable'));
    await saving;
    expect(ref.read(clipboardPeersProvider).unsaved, {'known': false});
    expect(await control.sync.text('known', 'ignored'), ClipboardDelivery.skipped);
    expect(host.calls, isEmpty);
    when(storage.setClipboardPeers(any)).thenAnswer((_) async {});
    await control.setEnabled('known', false);
    expect(ref.read(clipboardPeersProvider).unsaved, isEmpty);
    expect(ref.read(clipboardPeersProvider).enabled, isEmpty);
  });
  test('only explicit clipboard batches to authorized peers qualify, and the receiver checks the verified transport', () async {
    expect(ClipboardSync.canReserveFile('工作 2026 (2).pdf'), isTrue);
    for (final name in ['Q&A?.txt', ' report.txt', 'CON .txt', 'lpt².pdf', 'file*.jpg', 'folder/name.png', '.kaze-receive-file.txt']) {
      expect(ClipboardSync.canReserveFile(name), isFalse, reason: name);
    }
    final host = _Host();
    final sync = ClipboardSync(host: host, enabled: (peer) => peer == 'known');
    final device = Device.empty.copyWith(https: true, fingerprint: 'known');
    const path = r'C:\user\document.pdf';
    final picked = messageFile(path, fromClipboard: true);
    final typed = messageFile(path);
    expect(sync.shouldMark(device, [picked]), isTrue);
    expect(sync.shouldMark(device.copyWith(fingerprint: 'other'), [picked]), isFalse);
    expect(sync.shouldMark(device.copyWith(https: false), [picked]), isFalse);
    expect(sync.shouldMark(device, [picked, typed]), isFalse);
    final old = picked.copyWith(path: path, bytes: null);
    final replacement = old.copyWith();
    final stale = await sync.missingFiles([old, picked, typed]);
    expect(stale.single, same(old));
    expect(stale.contains(replacement), isFalse);

    FileDto item(String name, {bool marked = true, int size = 1}) => FileDto(
      id: name,
      fileName: name,
      size: size,
      fileType: FileType.other,
      hash: null,
      preview: null,
      metadata: marked ? const FileMetadata(lastModified: null, lastAccessed: null, kazeClipboard: true) : null,
    );
    final file = item('receipt.pdf');
    expect(sync.accepts('known', [file]), isTrue);
    expect(sync.accepts(null, [file]), isFalse);
    expect(sync.accepts('other', [file]), isFalse);
    for (final other in [item('file.txt', marked: false), item('app.exe'), item('folder/file.txt'), item('huge.bin', size: 1 << 30)]) {
      expect(sync.accepts('known', [file, other]), isFalse);
    }
    expect(host.calls, isEmpty);
  });

  test('turning sync back on never revives previous clipboard text or file writes', () async {
    final host = _Host();
    final storage = MockPersistenceService();
    when(storage.getClipboardPeers()).thenReturn({'one', 'two'});
    when(storage.setClipboardPeers(any)).thenAnswer((_) async {});
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(storage), clipboardHostProvider.overrideWithValue(host)]);
    addTearDown(ref.disposeContainer);
    final control = ref.notifier(clipboardPeersProvider);
    Future<void> toggle() async {
      await control.setEnabled('one', false);
      await control.setEnabled('one', true);
    }

    final first = control.sync.text('two', 'in progress');
    final queued = control.sync.text('one', 'superseded');
    await toggle();
    host.first.complete();
    expect(await first, ClipboardDelivery.copied);
    expect(await queued, ClipboardDelivery.skipped);
    final checking = control.sync.files('one', const {'id': '/cache/old'});
    await toggle();
    host.checked.complete();
    expect(await checking, ClipboardDelivery.skipped);
    expect(host.releases, 1);
    expect(await control.sync.text('one', 'new'), ClipboardDelivery.copied);
    expect(host.calls, ['in progress', 'new']);
  });

  test('revoking a queued peer cannot reinstate files superseded while their lease was pending', () async {
    final host = _Host();
    final sync = ClipboardSync(host: host, enabled: (_) => true);
    final earlier = sync.files('one', const {'id': '/cache/old'});
    final later = sync.text('two', 'newer');
    sync.revoke('two');
    host.checked.complete();
    expect(await earlier, ClipboardDelivery.skipped);
    expect(await later, ClipboardDelivery.skipped);
    expect(host.calls, isEmpty);
    expect(host.releases, 1);
  });

  test('busy clipboard coalesces writes and rechecks revocation without replay', () async {
    final host = _Host();
    final peers = {'one', 'two'};
    final sync = ClipboardSync(host: host, enabled: peers.contains);
    final first = sync.text('one', 'A');
    final old = sync.text('one', 'B');
    final pending = sync.text('two', 'C');
    peers.remove('two');
    host.first.complete();
    expect(await first, ClipboardDelivery.copied);
    expect(await old, ClipboardDelivery.skipped);
    expect(await pending, ClipboardDelivery.skipped);
    expect(host.calls, ['A']);
    expect(await sync.text('one', 'D'), ClipboardDelivery.copied);
    expect(host.calls, ['A', 'D']);
    sync.dispose();
    expect(await sync.text('one', 'E'), ClipboardDelivery.skipped);
  });

  test('file validation releases handles on revocation and platform failure', () async {
    final host = _Host();
    final peers = {'one'};
    final sync = ClipboardSync(host: host, enabled: peers.contains);
    addTearDown(sync.dispose);
    const receipts = {'id': '/cache/file'};
    final pending = sync.files('one', receipts);
    peers.clear();
    host.checked.complete();
    expect(await pending, ClipboardDelivery.skipped);
    expect(host.calls, isEmpty);
    expect(host.releases, 1);
    peers.add('one');
    expect(await sync.files('one', receipts), ClipboardDelivery.unavailable);
    expect(host.calls, ['/cache/file']);
    expect(host.releases, 2);
  });

  testWidgets('expiry is single-flight and parks busy copies after one retry until a change', (tester) async {
    final now = tester.binding.clock.now;
    final first = (id: 'busy', path: '/cache/first', expiresAt: now().add(const Duration(hours: 24)));
    final second = (id: 'new', path: '/cache/second', expiresAt: now().add(const Duration(hours: 25)));
    final changes = StreamController<void>.broadcast();
    final busy = Completer<Set<String>>();
    final calls = <List<String>>[];
    final deleted = <String>{};
    var loads = 0;
    final queue = ClipboardRetentionQueue(
      now: now,
      restore: () async {
        loads++;
        return [first];
      },
      changes: () => changes.stream,
      expire: (items) async {
        calls.add([for (final item in items) item.id]);
        if (calls.length == 1) return busy.future;
        return {
          for (final item in items)
            if (item.id != 'busy' || calls.length == 4) item.id,
        };
      },
      onRemoved: (paths) async => deleted.addAll(paths),
    );
    addTearDown(queue.dispose);
    addTearDown(changes.close);
    await queue.start();
    await queue.start();
    expect(loads, 1);
    await tester.pump(const Duration(hours: 23, minutes: 59, seconds: 59));
    expect(calls, isEmpty);
    await tester.pump(const Duration(seconds: 1));
    queue.track(second);
    await tester.pump(const Duration(minutes: 12));
    expect(calls, [
      ['busy'],
    ]);
    busy.complete({});
    await tester.pump();
    await tester.pump(const Duration(minutes: 29, seconds: 59));
    expect(calls, hasLength(1));
    await tester.pump(const Duration(seconds: 1));
    expect(calls, [
      ['busy'],
      ['busy'],
    ]);
    await tester.pump(const Duration(minutes: 18));
    expect(deleted, {second.path});
    await tester.pump(const Duration(days: 60));
    expect(calls, [
      ['busy'],
      ['busy'],
      ['new'],
    ]);
    changes.add(null);
    changes.add(null);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(calls, hasLength(4));
    expect(deleted, {first.path, second.path});
    expect(changes.hasListener, isFalse);
    queue.track(first);
    queue.dispose();
    await tester.pump(const Duration(days: 1));
    expect(calls, hasLength(4));
  });

  testWidgets('clipboard retention keeps release notifications received during a busy retry', (tester) async {
    final now = tester.binding.clock.now;
    final item = (id: 'busy', path: '/cache/busy', expiresAt: now().add(const Duration(seconds: 1)));
    final changes = StreamController<void>.broadcast();
    final second = Completer<Set<String>>();
    final third = Completer<Set<String>>();
    final deleted = <String>[];
    var checks = 0;
    var subscriptions = 0;
    final queue = ClipboardRetentionQueue(
      now: now,
      restore: () async => [item],
      changes: () {
        subscriptions++;
        return changes.stream;
      },
      expire: (items) async {
        checks++;
        if (checks == 1) return {};
        if (checks == 2) return second.future;
        if (checks == 3) return third.future;
        return {items.single.id};
      },
      onRemoved: (paths) async => deleted.addAll(paths),
    );
    addTearDown(queue.dispose);
    addTearDown(changes.close);
    await queue.start();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(minutes: 30));
    expect(checks, 2);
    changes.add(null);
    changes.add(null);
    await tester.pump(const Duration(seconds: 2));
    expect(checks, 2);
    second.complete({});
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(checks, 3);
    queue.retryReleased();
    queue.retryReleased();
    third.complete({});
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(checks, 4);
    expect(deleted, [item.path]);
    expect(subscriptions, 1);
    expect(changes.hasListener, isFalse);
  });

  testWidgets('clipboard retention retries a failed index restore on resume without polling', (tester) async {
    final now = tester.binding.clock.now;
    final old = (id: 'old', path: '/cache/old', expiresAt: now().subtract(const Duration(hours: 1)));
    final fresh = (id: 'fresh', path: '/cache/fresh', expiresAt: now().add(const Duration(hours: 24)));
    final restored = Completer<void>();
    final deleted = <String>[];
    var loads = 0;
    final queue = ClipboardRetentionQueue(
      now: now,
      restore: () async {
        if (++loads == 1) throw StateError('Index temporarily unavailable');
        await restored.future;
        return [old];
      },
      changes: () => const Stream.empty(),
      expire: (items) async => {for (final item in items) item.id},
      onRemoved: (paths) async => deleted.addAll(paths),
    );
    addTearDown(queue.dispose);
    await queue.start();
    await tester.pump(const Duration(hours: 1));
    expect(loads, 1);
    queue.retryReleased();
    queue.retryReleased();
    await tester.pump(const Duration(seconds: 1));
    expect(loads, 2);
    queue.track(fresh);
    restored.complete();
    await tester.pump();
    await tester.pump(Duration.zero);
    expect(deleted, [old.path]);
    queue.retryReleased();
    await tester.pump(const Duration(hours: 23));
    expect(loads, 2);
    expect(deleted, [old.path, fresh.path]);
  });
}
