import 'package:flutter/foundation.dart';
import 'package:localsend_app/pages/debug/discovery_debug_page.dart';
import 'package:localsend_app/pages/debug/http_logs_page.dart';
import 'package:localsend_app/pages/debug/security_debug_page.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/diagnostics_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/util/native/runtime_diagnostics.dart';
import 'package:localsend_app/widget/debug_entry.dart';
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Debugging'),
      ),
      body: ListView(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 30),
        children: [
          DebugEntry(
            name: 'Debug Mode',
            value: kDebugMode.toString(),
          ),
          DebugEntry(
            name: 'Portable Mode',
            value: portableMode ? 'true' : 'false',
          ),
          DebugEntry(
            name: 'Executable Path',
            value: runtime.executablePath,
          ),
          DebugEntry(
            name: 'Working Directory',
            value: runtime.workingDirectory,
          ),
          if (runtime.settingsPath != null)
            DebugEntry(
              name: 'Settings Path',
              value: runtime.settingsPath,
            ),
          DebugEntry(
            name: 'App Arguments',
            value: appArguments.isEmpty ? null : appArguments.map((e) => '"$e"').join(' '),
          ),
          DebugEntry(
            name: 'Dart SDK',
            value: runtime.dartSdk,
          ),
          const SizedBox(height: 20),
          const Text('More', style: DebugEntry.headerStyle),
          const SizedBox(height: 5),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              FilledButton(
                onPressed: () async => context.push(() => const SecurityDebugPage()),
                child: const Text('Security'),
              ),
              FilledButton(
                onPressed: () async => context.push(() => const DiscoveryDebugPage()),
                child: const Text('Discovery'),
              ),
              FilledButton(
                onPressed: () async => context.push(() => const HttpLogsPage()),
                child: const Text('HTTP Logs'),
              ),
              if (kDebugMode)
                FilledButton(
                  onPressed: () async => context.push(() => const RefenaTracingPage()),
                  child: const Text('Refena Tracing'),
                ),
              FilledButton(
                onPressed: () async {
                  await context
                      .read(settingsResetProvider)
                      .request(
                        confirm: () async {
                          final confirmed = await showDialog<bool>(
                            context: context,
                            builder: (dialog) => AlertDialog(
                              title: const Text('Clear settings?'),
                              content: const Text(
                                'This clears saved preferences, favorites, history and device identity. Restart the app afterward.',
                              ),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(dialog, false), child: const Text('Cancel')),
                                FilledButton(onPressed: () => Navigator.pop(dialog, true), child: const Text('Clear settings')),
                              ],
                            ),
                          );
                          return context.mounted && confirmed == true;
                        },
                      );
                },
                child: const Text('Clear settings'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
