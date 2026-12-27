import 'package:intl/intl.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/provider/logging/http_logs_provider.dart';
import 'package:localsend_app/util/ui/clipboard.dart';
import 'package:localsend_app/widget/copyable_text.dart';
import 'package:localsend_app/widget/responsive_list_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

final _dateFormat = DateFormat.Hms();

class HttpLogsPage extends StatelessWidget {
  const HttpLogsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final logs = context.ref.watch(httpLogsProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(t.diagnostics.httpLogs),
        actions: [
          IconButton(
            tooltip: t.diagnostics.copyLogs,
            icon: const Icon(Icons.copy),
            onPressed: logs.isEmpty
                ? null
                : () => context.copyWithFeedback(logs.map((log) => '[${_dateFormat.format(log.timestamp)}] ${log.log}').join('\n')),
          ),
        ],
      ),
      body: ResponsiveListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ElevatedButton(
              onPressed: () => context.ref.notifier(httpLogsProvider).clear(),
              child: Text(t.diagnostics.clearLogs),
            ),
          ),
          const SizedBox(height: 20),
          ...logs.map(
            (log) => CopyableText(
              prefix: TextSpan(
                text: '[${_dateFormat.format(log.timestamp)}] ',
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
              value: log.log,
            ),
          ),
        ],
      ),
    );
  }
}
