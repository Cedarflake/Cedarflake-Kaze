import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/util/native/cmd_helper.dart';

void main() {
  test('failed elevation and failed launches propagate to the troubleshooting page', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final calls = <String>[];
    Future<ProcessResult> fail(String executable, List<String> arguments, {bool runInShell = false}) async {
      calls.add(executable);
      if (!runInShell) {
        expect(arguments.last, contains('-Wait -PassThru'));
        expect(arguments.last, contains('first && second'));
        expect(arguments.last, isNot(contains('pause')));
      }
      return ProcessResult(1, 5, '', 'test failure');
    }

    for (final admin in [true, false]) {
      await expectLater(
        runTroubleshootCommands(['first', 'second'], adminPrivileges: admin, run: fail),
        throwsA(isA<ProcessException>()),
      );
    }
    expect(calls, ['powershell.exe', 'first']);
  });

  test('an unsupported host does not start an elevated process', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await expectLater(
      runTroubleshootCommands(['test'], adminPrivileges: true, run: (_, _, {bool runInShell = false}) => throw StateError('Unexpected launch')),
      throwsUnsupportedError,
    );
  });
}
