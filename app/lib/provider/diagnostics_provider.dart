import 'package:flutter/foundation.dart';
import 'package:localsend_app/feature/diagnostics/application/settings_reset.dart';
import 'package:localsend_app/feature/diagnostics/application/troubleshoot_action.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/util/native/cmd_helper.dart';
import 'package:localsend_app/util/native/macos_channel.dart' as macos;
import 'package:refena_flutter/refena_flutter.dart';

final settingsResetProvider = Provider((ref) => SettingsReset(clearSettings: () => ref.read(persistenceProvider).clear()));

class TroubleshootActions {
  const TroubleshootActions({this.execute = runTroubleshootCommands, this.openMacFirewall = macos.openFirewallSettings});
  final Future<void> Function(List<String>, {required bool adminPrivileges}) execute;
  final Future<void> Function() openMacFirewall;

  Map<TargetPlatform, TroubleshootAction> allowPort(int port) => {
    TargetPlatform.windows: CommandTroubleshootAction(
      adminPrivileges: true,
      commands: [
        'netsh advfirewall firewall add rule name="Cedarflake Kaze" dir=in action=allow protocol=TCP localport=$port',
        'netsh advfirewall firewall add rule name="Cedarflake Kaze" dir=in action=allow protocol=UDP localport=$port',
      ],
      execute: execute,
    ),
  };

  Map<TargetPlatform, TroubleshootAction> openFirewall() => {
    TargetPlatform.windows: CommandTroubleshootAction(adminPrivileges: false, commands: ['wf'], execute: execute),
    TargetPlatform.macOS: NativeTroubleshootAction(openMacFirewall),
  };
}
