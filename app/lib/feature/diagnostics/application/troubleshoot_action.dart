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
