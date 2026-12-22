// Modified by Cedarflake for Kaze: Explorer send and one-shot receive shortcuts.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/provider/next_receive_folder_provider.dart';
import 'package:logging/logging.dart';

final _logger = Logger('ContextMenuHelper');

Future<bool> enableContextMenu() async {
  if (defaultTargetPlatform != TargetPlatform.windows) {
    return false;
  }

  try {
    await _configureExplorer(enable: true);
    return await isContextMenuEnabled();
  } catch (e) {
    _logger.severe('Failed to enable context menu: $e');
    return false;
  }
}

Future<bool> disableContextMenu() async {
  try {
    switch (defaultTargetPlatform) {
      case TargetPlatform.windows:
        await _configureExplorer(enable: false);
        return true;
      default:
        return false;
    }
  } catch (e) {
    return false;
  }
}

Future<bool> isContextMenuEnabled() async {
  switch (defaultTargetPlatform) {
    case TargetPlatform.windows:
      return File(_sendShortcut).exists();
    default:
      return false;
  }
}

String get _sendShortcut => '${Platform.environment['APPDATA']}/Microsoft/Windows/SendTo/Kaze.lnk';

Future<void> _configureExplorer({required bool enable}) async {
  // Pass paths as data. In particular, a dollar sign in a user profile must stay literal.
  const script = r'''
$ErrorActionPreference = 'Stop'
$key = 'HKCU:\Software\Classes\Directory\Background\shell\Cedarflake.Kaze.Receive'
$send = $env:KAZE_SHORTCUT
$receive = Join-Path (Split-Path -LiteralPath $send) 'Kaze - Receive here.lnk'
if ($env:KAZE_ENABLE -eq '1') {
  $shell = New-Object -ComObject WScript.Shell
  foreach ($path in @($send, $receive)) {
    $link = $shell.CreateShortcut($path)
    $link.TargetPath = $env:KAZE_EXE
    $link.Arguments = if ($path -eq $receive) { $env:KAZE_FLAG } else { '' }
    $link.Save()
  }
  New-Item -Path "$key\command" -Force | Out-Null
  Set-Item -LiteralPath $key -Value $env:KAZE_LABEL
  Set-ItemProperty -LiteralPath $key -Name Icon -Value $env:KAZE_EXE
  Set-Item -LiteralPath "$key\command" -Value ('"{0}" {1} "%V\."' -f $env:KAZE_EXE, $env:KAZE_FLAG)
} else {
  foreach ($path in @($send, $receive, "$key\command", $key)) {
    if (Test-Path -LiteralPath $path) { Remove-Item -LiteralPath $path }
  }
}
''';
  final result = await Process.run(
    'powershell',
    ['-NoProfile', '-NonInteractive', '-Command', script],
    environment: {
      'KAZE_ENABLE': enable ? '1' : '0',
      'KAZE_SHORTCUT': _sendShortcut,
      'KAZE_EXE': Platform.resolvedExecutable,
      'KAZE_FLAG': receiveHereFlag,
      'KAZE_LABEL': 'Kaze · ${t.sendTab.receiveHere}',
    },
  );
  if (result.exitCode != 0) throw Exception(result.stderr);
}
