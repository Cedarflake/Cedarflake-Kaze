import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:localsend_app/util/native/platform_check.dart';

typedef TroubleshootCommandRunner = Future<ProcessResult> Function(String executable, List<String> arguments, {bool runInShell});

/// Runs the commands shown by an explicitly chosen troubleshoot action.
/// This host adapter does not choose commands or invoke itself.
Future<void> runTroubleshootCommands(
  List<String> commands, {
  required bool adminPrivileges,
  TroubleshootCommandRunner run = Process.run,
}) async {
  if (commands.isEmpty) return;
  if (adminPrivileges) {
    if (!checkPlatform([TargetPlatform.windows])) throw UnsupportedError('Windows only');
    // Wait for the reviewed commands, not just for PowerShell to launch.
    // A declined elevation or a non-zero command exit must reach the page.
    final joinedCommands = commands.join(' && ').replaceAll("'", "''");
    final result = await run('powershell.exe', [
      '-NoProfile',
      '-NonInteractive',
      '-Command',
      r"$ErrorActionPreference = 'Stop'; "
          r'$child = Start-Process -FilePath cmd.exe -Verb RunAs -Wait -PassThru -WindowStyle Hidden '
          "-ArgumentList '/d', '/c', '$joinedCommands'; "
          r'exit $child.ExitCode',
    ]);
    _checkExit(result);
    return;
  }
  for (final command in commands) {
    _checkExit(await run(command, [], runInShell: true));
  }
}

void _checkExit(ProcessResult result) {
  if (result.exitCode != 0) throw ProcessException('Troubleshoot', const [], 'Command failed', result.exitCode);
}
