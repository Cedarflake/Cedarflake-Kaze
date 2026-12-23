// Modified by Cedarflake for Kaze's resizable desktop workspace.
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/provider/window_dimensions_provider.dart';
import 'package:mockito/mockito.dart';

import '../../mocks.mocks.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const nativeChannel = MethodChannel('main-delegate-channel');
  const windowChannel = MethodChannel('window_manager');
  const screenChannel = MethodChannel('dev.leanflutter.plugins/screen_retriever');
  final legacyFrame = WindowDimensions(position: const Offset(120, 80), size: const Size(700, 550));

  late MockPersistenceService persistence;
  late List<MethodCall> nativeCalls;
  late List<MethodCall> windowCalls;
  late List<MethodCall> screenCalls;
  var nativeRestoreResult = false;
  String? windowState;
  var bounds = const Rect.fromLTWH(0, 0, 1000, 680);

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    persistence = MockPersistenceService();
    nativeCalls = [];
    windowCalls = [];
    screenCalls = [];
    nativeRestoreResult = false;
    windowState = null;
    bounds = const Rect.fromLTWH(0, 0, 1000, 680);
    when(persistence.getSaveWindowPlacement()).thenReturn(true);
    when(persistence.isPortableMode()).thenReturn(false);
    when(persistence.getWindowLastDimensions()).thenReturn(legacyFrame);

    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(nativeChannel, (call) async {
      nativeCalls.add(call);
      if (call.method == 'restoreWindowFrame') return nativeRestoreResult;
      return null;
    });
    messenger.setMockMethodCallHandler(windowChannel, (call) async {
      windowCalls.add(call);
      if (call.method == 'getBounds') {
        return {'x': bounds.left, 'y': bounds.top, 'width': bounds.width, 'height': bounds.height};
      }
      if (call.method.startsWith('is')) return call.method == windowState;
      return null;
    });
    messenger.setMockMethodCallHandler(screenChannel, (call) async {
      screenCalls.add(call);
      final display = {
        'id': 'primary',
        'name': 'Primary',
        'size': {'width': 1440.0, 'height': 900.0},
        'visibleSize': {'width': 1440.0, 'height': 900.0},
        'visiblePosition': {'dx': 0.0, 'dy': 0.0},
        'scaleFactor': 1.0,
      };
      if (call.method == 'getAllDisplays') {
        return {
          'displays': [display],
        };
      }
      if (call.method == 'getPrimaryDisplay') return display;
      if (call.method == 'getCursorScreenPoint') return {'dx': 500.0, 'dy': 400.0};
      return null;
    });
  });

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(nativeChannel, null);
    messenger.setMockMethodCallHandler(windowChannel, null);
    messenger.setMockMethodCallHandler(screenChannel, null);
  });

  for (final platform in [TargetPlatform.windows, TargetPlatform.linux, TargetPlatform.macOS]) {
    test('$platform sets only a minimum even with placement saving disabled', () async {
      debugDefaultTargetPlatformOverride = platform;
      when(persistence.getSaveWindowPlacement()).thenReturn(false);
      final controller = WindowDimensionsController(persistence);

      await controller.initDimensionsConfiguration();
      await controller.saveCurrentFrame();

      expect(windowCalls.first.method, 'setMinimumSize');
      final minimum = windowCalls.first.arguments as Map;
      expect(minimum['width'], 1000.0);
      expect(minimum['height'], 680.0);
      expect(windowCalls.map((call) => call.method), isNot(contains('setMaximumSize')));
      verifyNever(persistence.getWindowLastDimensions());
      verifyNever(persistence.setWindowWidth(any));
    });

    test('$platform clamps a previously narrow window without losing its position', () async {
      debugDefaultTargetPlatformOverride = platform;
      when(persistence.getWindowLastDimensions()).thenReturn(WindowDimensions(position: const Offset(80, 60), size: const Size(400, 500)));

      await WindowDimensionsController(persistence).initDimensionsConfiguration();

      expect(windowCalls.map((call) => call.method), ['setMinimumSize', 'setBounds']);
      final placement = windowCalls.last.arguments as Map;
      expect(placement['x'], 80.0);
      expect(placement['y'], 60.0);
      expect(placement['width'], 1000.0);
      expect(placement['height'], 680.0);
    });

    test('$platform respects larger saved dimensions and clamps each axis separately', () async {
      debugDefaultTargetPlatformOverride = platform;
      when(persistence.getWindowLastDimensions()).thenReturn(WindowDimensions(position: const Offset(50, 40), size: const Size(1250, 620)));

      await WindowDimensionsController(persistence).initDimensionsConfiguration();

      final placement = windowCalls.last.arguments as Map;
      expect(placement['width'], 1250.0);
      expect(placement['height'], 680.0);
    });

    test('$platform centers the default frame if only the old narrow frame would fit', () async {
      debugDefaultTargetPlatformOverride = platform;
      when(persistence.getWindowLastDimensions()).thenReturn(WindowDimensions(position: const Offset(960, 60), size: const Size(400, 500)));

      await WindowDimensionsController(persistence).initDimensionsConfiguration();

      final placement = windowCalls.last.arguments as Map;
      expect(placement['x'], 220.0);
      expect(placement['y'], 110.0);
      expect(placement['width'], isNull);
      expect(placement['height'], isNull);
    });
  }

  test('resizing from the top left saves both position and size', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    bounds = const Rect.fromLTWH(80, 60, 1200, 780);

    await WindowDimensionsController(persistence).saveCurrentFrame();

    verify(persistence.setWindowOffsetX(80)).called(1);
    verify(persistence.setWindowOffsetY(60)).called(1);
    verify(persistence.setWindowWidth(1200)).called(1);
    verify(persistence.setWindowHeight(780)).called(1);
  });

  for (final state in ['isMaximized', 'isMinimized', 'isFullScreen']) {
    test('$state preserves the last normal frame on exit', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      windowState = state;

      await WindowDimensionsController(persistence).saveCurrentFrame();

      verifyNever(persistence.setWindowOffsetX(any));
      verifyNever(persistence.setWindowOffsetY(any));
      verifyNever(persistence.setWindowWidth(any));
      verifyNever(persistence.setWindowHeight(any));
    });
  }

  test('macOS native frame wins over a legacy saved frame', () async {
    nativeRestoreResult = true;

    await WindowDimensionsController(persistence).initDimensionsConfiguration();

    expect(nativeCalls.map((call) => call.method), ['restoreWindowFrame', 'configureWindowFrameAutosave']);
    expect(nativeCalls.last.arguments, {'enabled': true});
    expect(windowCalls.map((call) => call.method), ['setMinimumSize']);
    verifyNever(persistence.getWindowLastDimensions());
    expect(screenCalls, isEmpty);
  });

  test('macOS ignores a legacy frame on a disconnected display', () async {
    when(persistence.getWindowLastDimensions()).thenReturn(
      WindowDimensions(position: const Offset(1200, 80), size: const Size(700, 550)),
    );

    await WindowDimensionsController(persistence).initDimensionsConfiguration();

    expect(windowCalls.where((call) => call.method == 'setBounds'), hasLength(1));
    final placement = windowCalls.last.arguments as Map;
    expect(placement['x'], 220.0);
    expect(placement['y'], 110.0);
    expect(placement['width'], isNull);
    expect(placement['height'], isNull);
    expect(nativeCalls.map((call) => call.method), ['restoreWindowFrame', 'configureWindowFrameAutosave']);
  });

  test('macOS migrates the legacy frame when no native frame exists', () async {
    await WindowDimensionsController(persistence).initDimensionsConfiguration();

    expect(nativeCalls.map((call) => call.method), ['restoreWindowFrame', 'configureWindowFrameAutosave']);
    expect(windowCalls.map((call) => call.method), ['setMinimumSize', 'setBounds']);
    expect((windowCalls[1].arguments as Map)['width'], 1000.0);
    expect((windowCalls[1].arguments as Map)['height'], 680.0);
    expect((windowCalls.last.arguments as Map)['x'], legacyFrame.position.dx);
    expect((windowCalls.last.arguments as Map)['y'], legacyFrame.position.dy);
    expect(screenCalls.map((call) => call.method), ['getAllDisplays']);
  });

  test('changing frame autosave preference does not restore a frame', () async {
    final controller = WindowDimensionsController(persistence);

    await controller.configureWindowFrameAutosave(enabled: false);
    await controller.configureWindowFrameAutosave(enabled: true);

    expect(nativeCalls.map((call) => call.method), ['configureWindowFrameAutosave', 'configureWindowFrameAutosave']);
    expect(nativeCalls.map((call) => call.arguments), [
      {'enabled': false},
      {'enabled': true},
    ]);
    expect(windowCalls, isEmpty);
  });

  test('macOS native autosave suppresses legacy placement writes', () async {
    final controller = WindowDimensionsController(persistence);

    await controller.saveCurrentFrame();

    verifyNever(persistence.setWindowOffsetX(any));
    verifyNever(persistence.setWindowOffsetY(any));
    verifyNever(persistence.setWindowWidth(any));
    verifyNever(persistence.setWindowHeight(any));
    expect(screenCalls, isEmpty);
  });

  test('portable macOS keeps the legacy placement path', () async {
    when(persistence.isPortableMode()).thenReturn(true);

    await WindowDimensionsController(persistence).initDimensionsConfiguration();

    expect(nativeCalls, isEmpty);
    expect(screenCalls.map((call) => call.method), ['getAllDisplays']);
    expect(windowCalls.map((call) => call.method), ['setMinimumSize', 'setBounds']);
    expect((windowCalls.last.arguments as Map)['x'], legacyFrame.position.dx);
    expect((windowCalls.last.arguments as Map)['y'], legacyFrame.position.dy);
  });
}
