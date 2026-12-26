import 'package:localsend_app/model/log_entry.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Session-local diagnostics. Only an explicit copy action exports entries.
class BoundedLog extends Notifier<List<LogEntry>> {
  static const capacity = 200;

  @override
  List<LogEntry> init() => const [];

  void addLog(String message) {
    final line = message.replaceAll(RegExp(r'[\r\n\t]+'), ' ');
    state = [
      ...state.skip(state.length >= capacity ? 1 : 0),
      LogEntry(timestamp: DateTime.now(), log: line),
    ];
  }

  void clear() => state = const [];

  @override
  String describeState(List<LogEntry> state) => '${state.length} logs';
}
