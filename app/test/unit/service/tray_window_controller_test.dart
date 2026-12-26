import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/window/tray_window_controller.dart';
import 'package:localsend_app/provider/animation_provider.dart';
import 'package:localsend_app/util/native/macos_channel.dart' as macos;
import 'package:localsend_app/util/native/tray_helper.dart';
import 'package:refena_flutter/refena_flutter.dart';

void main() {
  final messenger = TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  const native = MethodChannel('main-delegate-channel');
  const window = MethodChannel('window_manager');
  const codec = StandardMethodCodec();
  final calls = <MethodCall>[];
  bool visible = true;
  bool focused = true;
  Completer<void>? hideCompletion;

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    calls.clear();
    visible = true;
    focused = true;
    hideCompletion = null;
    messenger.setMockMethodCallHandler(window, (call) async {
      calls.add(call);
      switch (call.method) {
        case 'isMinimized':
          return false;
        case 'isVisible':
          return visible;
        case 'isFocused':
          return focused;
        case 'hide':
          await hideCompletion?.future;
      }
      return null;
    });
    messenger.setMockMethodCallHandler(native, (call) async {
      calls.add(call);
      return null;
    });
  });

  tearDown(() {
    messenger.setMockMethodCallHandler(window, null);
    messenger.setMockMethodCallHandler(native, null);
    native.setMethodCallHandler(null);
    debugDefaultTargetPlatformOverride = null;
  });

  Future<Object?> fromNative(MethodCall call) async {
    final reply = Completer<ByteData?>();
    await messenger.handlePlatformMessage(native.name, codec.encodeMethodCall(call), reply.complete);
    return codec.decodeEnvelope((await reply.future)!);
  }

  test('startup hidden state exists before the container and late native completion updates the exact ref', () async {
    final startup = StartupWindowSleep()..update(true);
    hideCompletion = Completer<void>();
    final hiding = hideToTray(onSleepChanged: startup.update);
    final owner = RefenaContainer(overrides: [sleepProvider.overrideWithInitialState((_) => startup.sleeping)]);
    addTearDown(owner.disposeContainer);
    startup.bind((sleeping) => owner.notifier(sleepProvider).setState((_) => sleeping));
    expect(owner.read(sleepProvider), true);
    // A late result must reach the originally bound container even if there
    // is no mounted default RefenaScope.
    owner.notifier(sleepProvider).setState((_) => false);
    hideCompletion!.complete();
    await hiding;
    expect(owner.read(sleepProvider), true);
    expect(calls.map((call) => call.method), ['hide', 'setSkipTaskbar']);
    expect(calls.last.arguments, {'isSkipTaskbar': true});
  });

  test('native show/hide updates only the passed ref after host operations, not other app state', () async {
    final owner = RefenaContainer();
    final other = RefenaContainer();
    addTearDown(owner.disposeContainer);
    addTearDown(other.disposeContainer);
    other.notifier(sleepProvider).setState((_) => true);
    await hideDesktopWindow(owner);
    expect(owner.read(sleepProvider), true);
    await showDesktopWindow(owner);
    expect(owner.read(sleepProvider), false);
    expect(other.read(sleepProvider), true);
    expect(calls.map((call) => call.method), ['hide', 'setSkipTaskbar', 'isMinimized', 'show', 'focus', 'setSkipTaskbar']);
    expect(calls.last.arguments, {'isSkipTaskbar': false});
  });

  test('incoming reveal does not wake a visible focused window; a hidden Windows window is shown without macOS taskbar calls', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final owner = RefenaContainer();
    addTearDown(owner.disposeContainer);
    owner.notifier(sleepProvider).setState((_) => true);
    await revealDesktopWindowForIncomingRequest(owner);
    expect(owner.read(sleepProvider), true);
    expect(calls.map((call) => call.method), ['isMinimized', 'isVisible', 'isFocused']);
    calls.clear();
    visible = false;
    await revealDesktopWindowForIncomingRequest(owner);
    expect(owner.read(sleepProvider), false);
    expect(calls.map((call) => call.method), ['isMinimized', 'isVisible', 'isMinimized', 'show', 'focus']);
  });

  test('macOS callback registration keeps share events, channel handshake and explicit awaited show operation', () async {
    final owner = RefenaContainer();
    addTearDown(owner.disposeContainer);
    owner.notifier(sleepProvider).setState((_) => true);
    await macos.setupMethodCallHandler(onShowWindow: () => showDesktopWindow(owner));
    expect(calls.single.method, 'methodChannelInitialized');

    final files = macos.pendingFilesStream.first;
    expect(await fromNative(const MethodCall('onPendingFiles', ['fixture.txt'])), isNull);
    expect(await files, ['fixture.txt']);
    final strings = macos.pendingStringsStream.first;
    expect(await fromNative(const MethodCall('onPendingStrings', ['fixture'])), isNull);
    expect(await strings, ['fixture']);
    expect(await fromNative(const MethodCall('showLocalSendFromMenuBar')), isNull);
    expect(owner.read(sleepProvider), false);
    expect(calls.map((call) => call.method), ['methodChannelInitialized', 'isMinimized', 'show', 'focus', 'setSkipTaskbar']);
  });
}
