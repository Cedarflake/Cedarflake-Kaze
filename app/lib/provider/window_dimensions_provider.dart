// Modified by Cedarflake for Kaze: restore only the position of the fixed desktop frame.
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/util/native/macos_channel.dart' as macos_channel;
import 'package:refena_flutter/refena_flutter.dart';
import 'package:screen_retriever/screen_retriever.dart';
import 'package:window_manager/window_manager.dart';

class WindowDimensions {
  final Offset position;
  final Size size;

  WindowDimensions({
    required this.position,
    required this.size,
  });
}

final windowDimensionProvider = Provider<WindowDimensionsController>((ref) {
  return WindowDimensionsController(ref.read(persistenceProvider));
});

class WindowDimensionsController {
  final PersistenceService _service;

  WindowDimensionsController(this._service);

  bool get _usesNativeWindowFrameAutosave => defaultTargetPlatform == TargetPlatform.macOS && !_service.isPortableMode();

  /// The host fixes the content size. Never restore a previous version's narrow frame.
  Future<void> initDimensionsConfiguration() async {
    final useSavedPlacement = _service.getSaveWindowPlacement();
    final restored = _usesNativeWindowFrameAutosave && useSavedPlacement && await macos_channel.restoreWindowFrame();
    if (!restored) {
      await _positionDesktopFrame(useSavedPlacement ? _service.getWindowLastDimensions()?.position : null);
    }
    await configureWindowFrameAutosave(enabled: useSavedPlacement);
  }

  Future<void> _positionDesktopFrame(Offset? position) async {
    final window = WindowManager.instance;
    if (position != null) {
      final frame = position & await window.getSize();
      final displays = await ScreenRetriever.instance.getAllDisplays();
      for (final display in displays) {
        final workArea = (display.visiblePosition ?? Offset.zero) & display.digestedSize;
        if (workArea.intersect(frame) == frame) {
          await window.setPosition(position);
          return;
        }
      }
    }
    await window.center();
  }

  Future<void> configureWindowFrameAutosave({required bool enabled}) async {
    if (_usesNativeWindowFrameAutosave) {
      await macos_channel.configureWindowFrameAutosave(enabled: enabled);
    }
  }

  Future<bool> isInScreenBounds(Offset windowPosition, [Size? windowSize]) async {
    final displays = await ScreenRetriever.instance.getAllDisplays();
    final sumWidth = displays.fold(0.0, (previousValue, element) => previousValue + element.digestedSize.width);
    final maxHeight = displays.fold(
      0.0,
      (previousValue, element) => previousValue > element.digestedSize.height ? previousValue : element.digestedSize.height,
    );
    final minX = displays.fold(0.0, (previousValue, element) {
      final currX = element.visiblePosition?.dx ?? 0;
      return currX < previousValue ? currX : previousValue;
    });
    final minY = displays.fold(0.0, (previousValue, element) {
      final currY = element.visiblePosition?.dy ?? 0;
      return currY < previousValue ? currY : previousValue;
    });
    final checkX = windowPosition.dx >= minX && windowPosition.dx + (windowSize?.width ?? 0) <= sumWidth;
    final checkY = windowPosition.dy >= minY && windowPosition.dy + (windowSize?.height ?? 0) <= maxHeight;

    return checkX && checkY;
  }

  Future<void> storeDimensions({
    required Offset windowOffset,
    required Size windowSize,
  }) async {
    if (_usesNativeWindowFrameAutosave) return;
    if (await isInScreenBounds(windowOffset)) {
      await _service.setWindowOffsetX(windowOffset.dx);
      await _service.setWindowOffsetY(windowOffset.dy);
      await _service.setWindowHeight(windowSize.height);
      await _service.setWindowWidth(windowSize.width);
    }
  }

  Future<void> storePosition({required Offset windowOffset}) async {
    if (_usesNativeWindowFrameAutosave) return;
    if (await isInScreenBounds(windowOffset)) {
      await _service.setWindowOffsetX(windowOffset.dx);
      await _service.setWindowOffsetY(windowOffset.dy);
    }
  }

  Future<void> storeSize({required Size windowSize}) async {
    if (_usesNativeWindowFrameAutosave) return;
    await _service.setWindowHeight(windowSize.height);
    await _service.setWindowWidth(windowSize.width);
  }
}

extension on Display {
  Size get digestedSize => visibleSize ?? size;
}
