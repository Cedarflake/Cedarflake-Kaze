import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/workspace/cache_maintenance.dart';
import 'package:localsend_app/feature/workspace/share_intake.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_app/util/native/share_intake.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:share_handler/share_handler.dart';

class _Ios extends Fake implements ShareHandlerPlatform {
  _Ios(this.initial, this.events, this.calls);
  final SharedMedia? initial;
  final Stream<SharedMedia> events;
  final List<String> calls;

  @override
  Future<SharedMedia?> getInitialSharedMedia() async {
    calls.add('initial');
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
    if (event case ActionDispatchedEvent(action: ClearCacheAction())) events.add('cache');
  }
}

RefenaContainer fixture(List<String> events) => RefenaContainer(
  observers: [_Observer(events)],
  overrides: [
    tvProvider.overrideWithValue(false),
    globalReduxProvider.overrideWithGlobalReducer(
      reducer: {
        HandleAppStartArgumentsAction: null,
        ClearCacheAction: null,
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

  test('Android first mount cleans after camera recovery and waits old subscription cancellation before a new mount', () async {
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
    final intake = WorkspaceShareIntake(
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
    expect(events, ['args', 'camera', 'cache', 'listen-first']);

    first.add(AndroidShareSignal.reading);
    await until(() => ref.read(openingShareProvider));
    first.add(shared('first draft', skipped: 2));
    await until(() => events.contains('failure-first'));
    expect(ref.read(openingShareProvider), false);
    expect(ref.read(homePageControllerProvider).sharedFiles, isNotEmpty);

    final remount = intake.start(appStart: false, onShareFailed: () => events.add('failure-second'));
    await until(() => events.contains('cancel-first'));
    expect(streams, 1);
    expect(events, ['args', 'camera', 'cache', 'listen-first', 'failure-first', 'cancel-first']);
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
    expect(events.where((event) => event == 'failure-first').length, 1);
    second.add(AndroidShareSignal.reading);
    await until(() => ref.read(openingShareProvider));
    second.addError(StateError('share provider unavailable'));
    await until(() => events.contains('failure-second'));
    expect(ref.read(openingShareProvider), false);
    expect(events.where((event) => event == 'cache').length, 1);
    expect(events.where((event) => event == 'args').length, 1);
  });

  test('Android restored camera data avoids clearing its cache before subscribing', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final events = <String>[];
    final ref = fixture(events);
    addTearDown(ref.disposeContainer);
    final controller = StreamController<AndroidShareEvent>(onListen: () => events.add('listen'));
    final intake = WorkspaceShareIntake(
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
    final intake = WorkspaceShareIntake(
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
    expect(events, ['args', 'initial', 'read:first', 'listen']);
    expect(ref.read(openingShareProvider), true);
    controller.add(SharedMedia(content: 'next'));
    await Future<void>.delayed(Duration.zero);
    expect(events, ['args', 'initial', 'read:first', 'listen']);
    initialDone.complete();
    await until(() => events.contains('read:next') && !ref.read(openingShareProvider));
    expect(events.last, 'read:next');

    await intake.start(appStart: false, onShareFailed: () => fail('Unexpected failure'));
    expect(events, ['args', 'initial', 'read:first', 'listen', 'read:next', 'cancel', 'listen']);
  });

  test('iOS no initial payload clears cache before listening only on first mount', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final events = <String>[];
    final ref = fixture(events);
    addTearDown(ref.disposeContainer);
    final controller = StreamController<SharedMedia>.broadcast(onListen: () => events.add('listen'), onCancel: () => events.add('cancel'));
    final intake = WorkspaceShareIntake(ref, intake: NativeShareIntake(iosHandler: () => _Ios(null, controller.stream, events)));
    addTearDown(() async {
      await intake.close();
      await controller.close();
    });
    await intake.start(appStart: true, onShareFailed: () => fail('Unexpected failure'));
    expect(events, ['args', 'initial', 'cache', 'listen']);
    await intake.start(appStart: false, onShareFailed: () => fail('Unexpected failure'));
    expect(events, ['args', 'initial', 'cache', 'listen', 'cancel', 'listen']);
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
    final oldIntake = WorkspaceShareIntake(
      oldRef,
      intake: NativeShareIntake(iosHandler: () => _Ios(SharedMedia(content: 'old'), oldController.stream, oldEvents)),
      dispatchIos: (_) => oldFinish.future,
    );
    final newIntake = WorkspaceShareIntake(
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
