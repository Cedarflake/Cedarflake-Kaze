import 'package:localsend_app/provider/animation_provider.dart';
import 'package:localsend_app/util/native/tray_helper.dart';
import 'package:refena_flutter/refena_flutter.dart';

void _setSleeping(Ref ref, bool sleeping) {
  if (!ref.container.disposed) ref.notifier(sleepProvider).setState((_) => sleeping);
}

/// Native window operations report their completed visibility change; this
/// application boundary owns the animation sleep-state effect.
Future<void> hideDesktopWindow(Ref ref) => hideToTray(onSleepChanged: (sleeping) => _setSleeping(ref, sleeping));

Future<void> showDesktopWindow(Ref ref) => showFromTray(onSleepChanged: (sleeping) => _setSleeping(ref, sleeping));

Future<void> revealDesktopWindowForIncomingRequest(Ref ref) =>
    revealWindowForIncomingRequest(onSleepChanged: (sleeping) => _setSleeping(ref, sleeping));

/// Startup may request native hide/show before the Refena container exists.
/// Keep its intended initial value and forward a later completion to the
/// exact container once it is available (not a global widget-scope lookup).
class StartupWindowSleep {
  bool _sleeping = false;
  void Function(bool)? _onSleepChanged;

  bool get sleeping => _sleeping;

  void update(bool sleeping) {
    _sleeping = sleeping;
    _onSleepChanged?.call(sleeping);
  }

  void bind(void Function(bool sleeping) onSleepChanged) {
    _onSleepChanged = onSleepChanged;
  }
}
