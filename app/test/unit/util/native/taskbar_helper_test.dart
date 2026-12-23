import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/util/native/taskbar_helper.dart';
import 'package:localsend_isolates/model/session_status.dart';

void main() {
  final messenger = TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  const channel = MethodChannel('main-delegate-channel');
  final calls = <(String, Object?)>[];

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    calls.clear();
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add((call.method, call.arguments));
      return null;
    });
  });

  tearDown(() {
    messenger.setMockMethodCallHandler(channel, null);
    debugDefaultTargetPlatformOverride = null;
  });

  test('dismissing a completed transfer restores the original Dock icon', () async {
    await TaskbarHelper.visualizeStatus(SessionStatus.finished);
    await TaskbarHelper.clearProgressBar();
    expect(calls, [('setDockIcon', TaskbarIcon.success.index), ('setDockIcon', TaskbarIcon.regular.index)]);
  });

  test('an auto-accepted batch replaces an error even at the same percentage', () async {
    await TaskbarHelper.setProgressBar(1, 2);
    await TaskbarHelper.visualizeStatus(SessionStatus.finishedWithErrors);
    await TaskbarHelper.setProgressBar(2, 4);
    await TaskbarHelper.setProgressBar(3, 4);
    expect(calls, [
      ('updateDockProgress', 0.5),
      ('setDockIcon', TaskbarIcon.error.index),
      ('setDockIcon', TaskbarIcon.regular.index),
      ('updateDockProgress', 0.5),
      ('updateDockProgress', 0.75),
    ]);
  });
}
