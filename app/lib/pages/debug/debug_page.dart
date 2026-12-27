import 'package:flutter/foundation.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/debug/discovery_debug_page.dart';
import 'package:localsend_app/pages/debug/http_logs_page.dart';
import 'package:localsend_app/pages/debug/security_debug_page.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/diagnostics_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/util/native/runtime_diagnostics.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/debug_entry.dart';
import 'package:localsend_app/widget/dialogs/diagnostic_reset_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

class DebugPage extends StatelessWidget {
  const DebugPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appArguments = context.watch(appArgumentsProvider);
    final portableMode = context.watch(persistenceProvider.select((state) => state.isPortableMode()));
    final runtime = readRuntimeDiagnostics();
    final labels = t.diagnostics;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.aboutPage.diagnostics),
      ),
      body: ListView(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 30),
        children: [
          DebugEntry(
            name: labels.debugMode,
            value: kDebugMode ? t.general.on : t.general.off,
          ),
          DebugEntry(
            name: labels.portableMode,
            value: portableMode ? t.general.on : t.general.off,
          ),
          DebugEntry(
            name: labels.executable,
            value: runtime.executablePath,
          ),
          DebugEntry(
            name: labels.workingDirectory,
            value: runtime.workingDirectory,
          ),
          if (runtime.settingsPath != null)
            DebugEntry(
              name: labels.settingsPath,
              value: runtime.settingsPath,
            ),
          DebugEntry(
            name: labels.arguments,
            value: appArguments.isEmpty ? null : appArguments.map((e) => '"$e"').join(' '),
          ),
          DebugEntry(
            name: 'Dart SDK',
            value: runtime.dartSdk,
          ),
          const SizedBox(height: 20),
          Text(t.settingsTab.other.title, style: DebugEntry.headerStyle),
          const SizedBox(height: 5),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              FilledButton(
                onPressed: () async => context.push(() => const SecurityDebugPage()),
                child: Text(t.changelogPage.security),
              ),
              FilledButton(
                onPressed: () async => context.push(() => const DiscoveryDebugPage()),
                child: Text(labels.discovery),
              ),
              FilledButton(
                onPressed: () async => context.push(() => const HttpLogsPage()),
                child: Text(labels.httpLogs),
              ),
              if (kDebugMode)
                FilledButton(
                  onPressed: () async => context.push(() => const RefenaTracingPage()),
                  child: const Text('Refena Tracing'),
                ),
              FilledButton(
                onPressed: () async {
                  try {
                    await context.read(settingsResetProvider).request(confirm: () => DiagnosticResetDialog.confirm(context, identity: false));
                  } catch (_) {
                    if (context.mounted) context.showSnackBar(t.failures.setting);
                  }
                },
                child: Text(labels.clearSettings),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
