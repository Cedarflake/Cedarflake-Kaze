import 'package:localsend_app/provider/animation_provider.dart';
import 'package:localsend_app/util/native/tray_helper.dart';
import 'package:refena_flutter/refena_flutter.dart';

void _setSleeping(Ref ref, bool sleeping) {
  ref.notifier(sleepProvider).setState((_) => sleeping);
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
  Ref? _ref;

  bool get sleeping => _sleeping;

  void update(bool sleeping) {
    _sleeping = sleeping;
    final ref = _ref;
    if (ref != null) _setSleeping(ref, sleeping);
  }

  void bind(Ref ref) {
    _ref = ref;
  }
}
