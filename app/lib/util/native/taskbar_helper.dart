// Modified by Cedarflake for Kaze: clear the previous Dock result when the transfer changes.
import 'package:localsend_app/util/native/macos_channel.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/native/taskbar_icon.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:material_ui/material_ui.dart';
import 'package:windows_taskbar/windows_taskbar.dart';

export 'package:localsend_app/util/native/taskbar_icon.dart';

class TaskbarHelper {
  static final _isWindows = checkPlatform([TargetPlatform.windows]);
  static final _isMacos = checkPlatform([TargetPlatform.macOS]);
  static int? _lastProgressPercent;
  static TaskbarIcon _dockIcon = TaskbarIcon.regular;

  static Future<void> clearProgressBar() async {
    _lastProgressPercent = null;
    if (_isWindows) {
      await WindowsTaskbar.setProgressMode(TaskbarProgressMode.noProgress);
    } else if (_isMacos) {
      await setTaskbarIcon(TaskbarIcon.regular);
    }
  }

  static Future<void> setProgressBar(int progress, int total) async {
    // Auto-accepted batches can start without a waiting state between transfers.
    if (_isMacos && _dockIcon != TaskbarIcon.regular) {
      await setTaskbarIcon(TaskbarIcon.regular);
    }
    // Scale down to 0-100 range because Windows Taskbar only supports 32-bit integers
    // This ensures that files with a size of 2^32 bytes or greater can still be displayed correctly
    if (total > 0 && total != double.maxFinite.toInt()) {
      final (digestedProgress, digestedTotal) = _scaleRange(progress, total);
      if (_lastProgressPercent == digestedProgress) {
        return;
      }
      _lastProgressPercent = digestedProgress;
      try {
        if (_isWindows) {
          await WindowsTaskbar.setProgress(digestedProgress, digestedTotal);
        } else if (_isMacos) {
          await updateDockProgress(digestedProgress / digestedTotal);
        }
      } catch (_) {
        _lastProgressPercent = null;
        rethrow;
      }
    } else {
      _lastProgressPercent = null;
      if (_isWindows) {
        await WindowsTaskbar.setProgressMode(TaskbarProgressMode.indeterminate);
      }
    }
  }

  static Future<void> setProgressBarMode(int mode) async {
    _lastProgressPercent = null;
    if (_isWindows) {
      await WindowsTaskbar.setProgressMode(mode);
    }
  }

  static Future<void> setTaskbarIcon(TaskbarIcon icon) async {
    if (_isMacos) {
      _lastProgressPercent = null;
      _dockIcon = icon;
      await setDockIcon(icon);
    }
  }

  static Future<void> visualizeStatus(SessionStatus? status) async {
    // macOS handling
    switch (status) {
      case SessionStatus.finished:
        await TaskbarHelper.setTaskbarIcon(TaskbarIcon.success);
        break;
      case SessionStatus.declined:
      case SessionStatus.recipientBusy:
      case SessionStatus.finishedWithErrors:
      case SessionStatus.canceledBySender:
      case SessionStatus.canceledByReceiver:
        await TaskbarHelper.setTaskbarIcon(TaskbarIcon.error);
        break;
      default:
        await TaskbarHelper.setTaskbarIcon(TaskbarIcon.regular);
    }

    // Windows handling
    switch (status) {
      case SessionStatus.waiting:
        await TaskbarHelper.setProgressBarMode(TaskbarProgressMode.indeterminate);
        break;
      case SessionStatus.declined:
      case SessionStatus.recipientBusy:
      case SessionStatus.finishedWithErrors:
      case SessionStatus.canceledBySender:
      case SessionStatus.canceledByReceiver:
        await TaskbarHelper.setProgressBarMode(TaskbarProgressMode.error);
        break;
      default:
        await TaskbarHelper.setProgressBarMode(TaskbarProgressMode.normal);
    }
  }
}

(int, int) _scaleRange(int progress, int total) {
  final percentage = progress / total;
  return ((percentage * 100).toInt(), 100);
}
