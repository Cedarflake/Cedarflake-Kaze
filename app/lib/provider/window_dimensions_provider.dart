// Modified by Cedarflake for Kaze's minimum desktop size and window placement.
import 'dart:math' as math;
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
  static const _minimumSize = Size(1000, 680);
  final PersistenceService _service;

  WindowDimensionsController(this._service);

  bool get _usesNativeWindowFrameAutosave => defaultTargetPlatform == TargetPlatform.macOS && !_service.isPortableMode();

  Future<void> initDimensionsConfiguration() async {
    await windowManager.setMinimumSize(_minimumSize);
    final useSavedPlacement = _service.getSaveWindowPlacement();
    final restored = _usesNativeWindowFrameAutosave && useSavedPlacement && await macos_channel.restoreWindowFrame();
    if (!restored) {
      await _restoreDesktopFrame(useSavedPlacement ? _service.getWindowLastDimensions() : null);
    }
    await configureWindowFrameAutosave(enabled: useSavedPlacement);
  }

  Future<void> _restoreDesktopFrame(WindowDimensions? saved) async {
    if (saved != null) {
      final frame =
          saved.position &
          Size(
            math.max(saved.size.width, _minimumSize.width),
            math.max(saved.size.height, _minimumSize.height),
          );
      final displays = await ScreenRetriever.instance.getAllDisplays();
      for (final display in displays) {
        final workArea = (display.visiblePosition ?? Offset.zero) & display.digestedSize;
        if (workArea.intersect(frame) == frame) {
          await windowManager.setBounds(frame);
          return;
        }
      }
    }
    await windowManager.center();
  }

  Future<void> configureWindowFrameAutosave({required bool enabled}) async {
    if (_usesNativeWindowFrameAutosave) {
      await macos_channel.configureWindowFrameAutosave(enabled: enabled);
    }
  }

  Future<void> saveCurrentFrame() async {
    if (_usesNativeWindowFrameAutosave || !_service.getSaveWindowPlacement()) return;
    if (await windowManager.isMaximized() || await windowManager.isMinimized() || await windowManager.isFullScreen()) return;

    // Dragging the top or left edge changes both position and size.
    final frame = await windowManager.getBounds();
    await _service.setWindowOffsetX(frame.left);
    await _service.setWindowOffsetY(frame.top);
    await _service.setWindowHeight(frame.height);
    await _service.setWindowWidth(frame.width);
  }
}

extension on Display {
  Size get digestedSize => visibleSize ?? size;
}
