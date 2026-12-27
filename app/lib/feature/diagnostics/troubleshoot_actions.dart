import 'package:flutter/foundation.dart';
import 'package:localsend_app/util/native/cmd_helper.dart';
import 'package:localsend_app/util/native/macos_channel.dart' as macos;

/// A support command has an explicit preview. It is never run automatically.
abstract interface class TroubleshootAction {
  List<String>? get commands;
  Future<void> runFix();
}

class CommandTroubleshootAction implements TroubleshootAction {
  CommandTroubleshootAction({required this.adminPrivileges, required List<String> commands, required this.execute})
    : commands = List.unmodifiable(commands);
  final bool adminPrivileges;
  @override
  final List<String> commands;
  final Future<void> Function(List<String> commands, {required bool adminPrivileges}) execute;

  @override
  Future<void> runFix() => execute(commands, adminPrivileges: adminPrivileges);
}

class NativeTroubleshootAction implements TroubleshootAction {
  const NativeTroubleshootAction(this.action);
  final Future<void> Function() action;
  @override
  List<String>? get commands => null;
  @override
  Future<void> runFix() => action();
}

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
