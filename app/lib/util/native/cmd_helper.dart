import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:logging/logging.dart';

final _logger = Logger('CmdHelper');

/// Runs [commands] in cmd having admin privileges.
Future<void> runWindowsCommandAsAdmin(List<String> commands) async {
  try {
    final joinedCommands = commands.join(' & ');
    await Process.run(
      'powershell',
      [
        '-Command',
        "Start-Process -Verb RunAs cmd.exe -Args '/c', '$joinedCommands & echo. & pause'",
      ],
    );
  } catch (e) {
    _logger.warning('Could not run command as admin', e);
  }
}

/// Runs the commands shown by an explicitly chosen troubleshoot action.
/// This host adapter does not choose commands or invoke itself.
Future<void> runTroubleshootCommands(List<String> commands, {required bool adminPrivileges}) async {
  if (adminPrivileges) {
    if (checkPlatform([TargetPlatform.windows])) {
      await runWindowsCommandAsAdmin(commands);
    } else {
      throw 'Admin privileges are only implemented on Windows.';
    }
  } else {
    for (final c in commands) {
      await Process.run(c, [], runInShell: true);
    }
  }
}
