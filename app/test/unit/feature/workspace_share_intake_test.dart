import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/share_intake_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_app/util/native/share_intake.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:share_handler/share_handler.dart';

class _Ios extends Fake implements ShareHandlerPlatform {
  _Ios(this.initial, this.events, this.calls, {this.initialGate});
  final Completer<void>? initialGate;
  final SharedMedia? initial;
  final Stream<SharedMedia> events;
  final List<String> calls;

  @override
  Future<SharedMedia?> getInitialSharedMedia() async {
    calls.add('initial');
    if (initialGate != null) await initialGate!.future;
    return initial;
  }

  @override
  Stream<SharedMedia> get sharedMediaStream => events;
}

class _Observer extends RefenaObserver {
  _Observer(this.events);
  final List<String> events;

  @override
  void handleEvent(RefenaEvent event) {
    if (event case ActionDispatchedEvent(action: HandleAppStartArgumentsAction())) events.add('args');
  }
}

RefenaContainer fixture(List<String> events, {bool tv = false}) => RefenaContainer(
  observers: [_Observer(events)],
  overrides: [
    tvProvider.overrideWithValue(tv),
    globalReduxProvider.overrideWithGlobalReducer(
      reducer: {
        HandleAppStartArgumentsAction: null,
      },
    ),
  ],
);

Future<void> until(bool Function() ready) async {
  for (var i = 0; i < 50 && !ready(); i++) {
    await Future<void>.delayed(Duration.zero);
  }
  expect(ready(), true);
}

AndroidShare shared(String message, {int skipped = 0}) => AndroidShare.fromMap({'text': message, 'files': <Object?>[], 'skipped': skipped});

void main() {
  test('native intake projects plugin payloads without losing attachment paths, order, Android URIs or timestamps', () async {
    final initial = SharedMedia(
      content: 'initial message',
      attachments: [
        SharedAttachment(path: 'fixture-a.jpg', type: SharedAttachmentType.image),
        null,
        SharedAttachment(path: 'fixture-b.bin', type: SharedAttachmentType.file),
      ],
    );
    final calls = <String>[];
    final intake = NativeShareIntake(
      iosHandler: () => _Ios(
        initial,
        Stream.value(
          SharedMedia(
            content: 'live',
            attachments: [SharedAttachment(path: 'fixture-live.bin', type: SharedAttachmentType.file)],
          ),
        ),
        calls,
      ),
    );
    final feed = intake.openIosFeed();
    final payload = (await feed.initialMedia())!;
    expect(payload.content, 'initial message');
    expect(payload.attachmentPaths, ['fixture-a.jpg', 'fixture-b.bin']);
    expect(calls, ['initial']);
    final live = await feed.liveMedia.single;
    expect(live.content, 'live');
    expect(live.attachmentPaths, ['fixture-live.bin']);
    final android = AndroidShare.fromMap({
      'text': 'fixture share',
      'files': [
        {'name': 'fixture.jpg', 'size': 100, 'uri': 'content://fixture/document/1', 'lastModified': '2020-01-02T03:04:05Z'},
      ],
      'skipped': 2,
    });
    expect((android.text, android.skipped), ('fixture share', 2));
    expect(
      (android.files.single.uri, android.files.single.size, android.files.single.lastModified),
      ('content://fixture/document/1', 100, '2020-01-02T03:04:05Z'),
    );
  });
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('Android restores the camera once and waits for the old subscription before remounting', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final events = <String>[];
    final ref = fixture(events);
    addTearDown(ref.disposeContainer);
    final cancelDone = Completer<void>();
    final first = StreamController<AndroidShareEvent>(
      onListen: () => events.add('listen-first'),
      onCancel: () async {
        events.add('cancel-first');
        await cancelDone.future;
      },
    );
    final second = StreamController<AndroidShareEvent>(
      onListen: () => events.add('listen-second'),
      onCancel: () => events.add('cancel-second'),
    );
    int streams = 0;
    final intake = bindShareIntake(
      ref,
      restoreCamera: (_) async {
        events.add('camera');
        return false;
      },
      intake: NativeShareIntake(listenAndroid: () => streams++ == 0 ? first.stream : second.stream),
    );
    addTearDown(() async {
      if (!cancelDone.isCompleted) cancelDone.complete();
      await intake.close();
      if (streams >= 1) {
        await first.close();
      } else {
        unawaited(first.close());
      }
      if (streams >= 2) {
        await second.close();
      } else {
        unawaited(second.close());
      }
    });
    await intake.start(appStart: true, onShareFailed: () => events.add('failure-first'));
    expect(events, ['args', 'camera', 'listen-first']);

    first.add(AndroidShareSignal.reading);
    await until(() => ref.read(openingShareProvider));
    first.add(shared('first draft', skipped: 2));
    await until(() => ref.read(homePageControllerProvider).shareIncomplete);
    expect(ref.read(openingShareProvider), false);
    expect(ref.read(homePageControllerProvider).sharedFiles, isNotEmpty);

    final remount = intake.start(appStart: false, onShareFailed: () => events.add('failure-second'));
    await until(() => events.contains('cancel-first'));
    expect(streams, 1);
    expect(events, ['args', 'camera', 'listen-first', 'cancel-first']);
    cancelDone.complete();
    await remount;
    expect(streams, 2);
    expect(events.last, 'listen-second');
    final previousDraft = ref.read(homePageControllerProvider).sharedFiles;
    first.add(AndroidShareSignal.reading);
    first.add(shared('late event from cancelled subscription', skipped: 1));
    await Future<void>.delayed(Duration.zero);
    expect(ref.read(openingShareProvider), false);
    expect(ref.read(homePageControllerProvider).sharedFiles, same(previousDraft));
    expect(events, isNot(contains('failure-first')));
    second.add(AndroidShareSignal.reading);
    await until(() => ref.read(openingShareProvider));
    expect(ref.read(homePageControllerProvider).sharedFiles, isNull);
    expect(ref.read(homePageControllerProvider).shareIncomplete, isFalse);
    second.addError(StateError('share provider unavailable'));
    await until(() => events.contains('failure-second'));
    expect(ref.read(openingShareProvider), false);
    expect(events.where((event) => event == 'camera').length, 1);
    expect(events.where((event) => event == 'args').length, 1);
  });

  for (final tv in [false, true]) {
    test('a lost cached Android attachment preserves the other items and reports once (TV: $tv)', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final events = <String>[];
      final ref = fixture(events, tv: tv);
      if (tv) ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'local'));
      addTearDown(ref.disposeContainer);
      final dir = await Directory.systemTemp.createTemp('kaze-removed-share-');
      addTearDown(dir.delete);
      final stream = StreamController<AndroidShareEvent>();
      final reported = Completer<void>();
      final intake = bindShareIntake(ref, intake: NativeShareIntake(listenAndroid: () => stream.stream));
      addTearDown(() async {
        await intake.close();
        await stream.close();
      });
      await intake.start(
        appStart: false,
        onShareFailed: () {
          events.add('failed');
          if (!reported.isCompleted) reported.complete();
        },
      );
      stream.add(AndroidShareSignal.reading);
      stream.add(
        AndroidShare.fromMap({
          'text': 'caption',
          'files': [
            {'name': 'missing.jpg', 'uri': File.fromUri(dir.uri.resolve('missing.jpg')).path, 'size': 3},
            {'name': 'ready.jpg', 'uri': 'content://photos/ready', 'size': 4},
          ],
          'skipped': 1,
        }),
      );
      if (tv) {
        await reported.future.timeout(const Duration(seconds: 5));
      } else {
        await until(() => ref.read(homePageControllerProvider).shareIncomplete);
      }
      final selection = tv ? ref.read(selectedSendingFilesProvider) : ref.read(homePageControllerProvider).sharedFiles;
      expect(selection?.map((file) => file.path), [if (tv) null, null, 'content://photos/ready']);
      expect(ref.read(openingShareProvider), isFalse);
      expect(events.where((e) => e == 'failed'), hasLength(tv ? 1 : 0));
    });
  }

  test('Android restores camera data before receiving subsequent shares', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final events = <String>[];
    final ref = fixture(events);
    addTearDown(ref.disposeContainer);
    final controller = StreamController<AndroidShareEvent>(onListen: () => events.add('listen'));
    final intake = bindShareIntake(
      ref,
      restoreCamera: (_) async {
        events.add('camera recovered');
        return true;
      },
      intake: NativeShareIntake(listenAndroid: () => controller.stream),
    );
    addTearDown(() async {
      await intake.close();
      if (events.contains('listen')) {
        await controller.close();
      } else {
        unawaited(controller.close());
      }
    });
    await intake.start(appStart: true, onShareFailed: () => fail('Unexpected failure'));
    expect(events, ['args', 'camera recovered', 'listen']);
  });

  test('iOS subscribes while initial processing is pending but delivers later payloads only after it completes', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final events = <String>[];
    final ref = fixture(events);
    addTearDown(ref.disposeContainer);
    final initialDone = Completer<void>();
    final controller = StreamController<SharedMedia>.broadcast(
      onListen: () => events.add('listen'),
      onCancel: () => events.add('cancel'),
    );
    final handler = _Ios(SharedMedia(content: 'first'), controller.stream, events);
    final intake = bindShareIntake(
      ref,
      intake: NativeShareIntake(iosHandler: () => handler),
      dispatchIos: (payload) async {
        events.add('read:${payload.content}');
        if (payload.content == 'first') await initialDone.future;
      },
    );
    addTearDown(() async {
      if (!initialDone.isCompleted) initialDone.complete();
      await intake.close();
      await controller.close();
    });
    await intake.start(appStart: true, onShareFailed: () => fail('Unexpected failure'));
    expect(events, ['args', 'initial', 'listen', 'read:first']);
    expect(ref.read(openingShareProvider), true);
    controller.add(SharedMedia(content: 'next'));
    await Future<void>.delayed(Duration.zero);
    expect(events, ['args', 'initial', 'listen', 'read:first']);
    initialDone.complete();
    await until(() => events.contains('read:next') && !ref.read(openingShareProvider));
    expect(events.last, 'read:next');

    await intake.start(appStart: false, onShareFailed: () => fail('Unexpected failure'));
    expect(events, ['args', 'initial', 'listen', 'read:first', 'read:next', 'cancel', 'listen']);
  });

  test('iOS retains a live share arriving while the plugin resolves its initial payload', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final calls = <String>[];
    final ref = fixture(calls);
    addTearDown(ref.disposeContainer);
    final gate = Completer<void>();
    final source = StreamController<SharedMedia>.broadcast();
    final handler = _Ios(SharedMedia(content: 'initial payload'), source.stream, calls, initialGate: gate);
    final intake = bindShareIntake(
      ref,
      intake: NativeShareIntake(iosHandler: () => handler),
      dispatchIos: (payload) async => calls.add('read:${payload.content}'),
    );
    addTearDown(() async {
      await intake.close();
      await source.close();
    });
    final starting = intake.start(appStart: true, onShareFailed: () => fail('unexpected share error'));
    await until(() => calls.contains('initial'));
    source.add(SharedMedia(content: 'later payload'));
    gate.complete();
    await starting;
    await Future<void>.delayed(Duration.zero);
    expect(calls.where((event) => event.startsWith('read:')), ['read:initial payload', 'read:later payload']);
    expect(ref.read(openingShareProvider), isFalse);
  });

  test('iOS checks for the initial attachment only on first mount', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final events = <String>[];
    final ref = fixture(events);
    addTearDown(ref.disposeContainer);
    final controller = StreamController<SharedMedia>.broadcast(onListen: () => events.add('listen'), onCancel: () => events.add('cancel'));
    final intake = bindShareIntake(ref, intake: NativeShareIntake(iosHandler: () => _Ios(null, controller.stream, events)));
    addTearDown(() async {
      await intake.close();
      await controller.close();
    });
    await intake.start(appStart: true, onShareFailed: () => fail('Unexpected failure'));
    expect(events, ['args', 'initial', 'listen']);
    await intake.start(appStart: false, onShareFailed: () => fail('Unexpected failure'));
    expect(events, ['args', 'initial', 'listen', 'cancel', 'listen']);
  });

  test('a retired iOS read cannot finish loading or report a failure for the next share in the same container', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final events = <String>[];
    final ref = fixture(events);
    addTearDown(ref.disposeContainer);
    final source = StreamController<SharedMedia>.broadcast();
    final old = Completer<void>();
    final current = Completer<void>();
    final intake = bindShareIntake(
      ref,
      intake: NativeShareIntake(iosHandler: () => _Ios(SharedMedia(content: 'old'), source.stream, events)),
      dispatchIos: (payload) {
        events.add('read:${payload.content}');
        return payload.content == 'old' ? old.future : current.future;
      },
    );
    addTearDown(() async {
      if (!old.isCompleted) old.complete();
      if (!current.isCompleted) current.complete();
      await intake.close();
      await source.close();
    });
    await intake.start(appStart: true, onShareFailed: () => events.add('old-error'));
    await intake.start(appStart: false, onShareFailed: () => events.add('current-error'));
    source.add(SharedMedia(content: 'current'));
    await until(() => events.contains('read:current'));
    old.completeError(StateError('retired'));
    await Future<void>.delayed(Duration.zero);
    expect(ref.read(openingShareProvider), isTrue);
    expect(events.where((event) => event.endsWith('-error')), isEmpty);
    current.complete();
    await until(() => !ref.read(openingShareProvider));
  });

  test('closing while the camera is recovering prevents a late Android subscription', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final events = <String>[];
    final ref = fixture(events);
    addTearDown(ref.disposeContainer);
    final camera = Completer<bool>();
    final feed = StreamController<AndroidShareEvent>.broadcast();
    final intake = bindShareIntake(
      ref,
      intake: NativeShareIntake(listenAndroid: () => feed.stream),
      restoreCamera: (_) {
        events.add('camera');
        return camera.future;
      },
    );
    addTearDown(() async {
      await intake.close();
      await feed.close();
    });
    final start = intake.start(appStart: true, onShareFailed: () => fail('unexpected share error'));
    await until(() => events.contains('camera'));
    await intake.close();
    camera.complete(false);
    await start;
    expect(feed.hasListener, isFalse);
  });

  test('late iOS completion from the retiring owner updates only its own container', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final oldEvents = <String>[];
    final newEvents = <String>[];
    final oldRef = fixture(oldEvents);
    final newRef = fixture(newEvents);
    addTearDown(oldRef.disposeContainer);
    addTearDown(newRef.disposeContainer);
    expect(oldRef.read(workspaceShareIntakeProvider), isNot(same(newRef.read(workspaceShareIntakeProvider))));
    final oldController = StreamController<SharedMedia>.broadcast();
    final newController = StreamController<SharedMedia>.broadcast();
    final oldFinish = Completer<void>();
    final newFinish = Completer<void>();
    final oldIntake = bindShareIntake(
      oldRef,
      intake: NativeShareIntake(iosHandler: () => _Ios(SharedMedia(content: 'old'), oldController.stream, oldEvents)),
      dispatchIos: (_) => oldFinish.future,
    );
    final newIntake = bindShareIntake(
      newRef,
      intake: NativeShareIntake(iosHandler: () => _Ios(SharedMedia(content: 'new'), newController.stream, newEvents)),
      dispatchIos: (_) => newFinish.future,
    );
    addTearDown(() async {
      if (!oldFinish.isCompleted) oldFinish.complete();
      if (!newFinish.isCompleted) newFinish.complete();
      await oldIntake.close();
      await newIntake.close();
      await oldController.close();
      await newController.close();
    });
    await oldIntake.start(appStart: true, onShareFailed: () => fail('Unexpected old failure'));
    await oldIntake.close();
    await newIntake.start(appStart: true, onShareFailed: () => fail('Unexpected new failure'));
    expect(oldRef.read(openingShareProvider), true);
    expect(newRef.read(openingShareProvider), true);
    oldFinish.complete();
    await until(() => !oldRef.read(openingShareProvider));
    expect(newRef.read(openingShareProvider), true);
    newFinish.complete();
    await until(() => !newRef.read(openingShareProvider));
  });
}
