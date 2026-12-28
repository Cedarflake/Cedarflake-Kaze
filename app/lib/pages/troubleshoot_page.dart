import 'package:localsend_app/feature/diagnostics/application/troubleshoot_action.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/provider/diagnostics_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/responsive_list_view.dart';
import 'package:localsend_app/widget/settings_section.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:logging/logging.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

class TroubleshootPage extends StatelessWidget {
  const TroubleshootPage({this.actions = const TroubleshootActions(), super.key});

  final TroubleshootActions actions;

  @override
  Widget build(BuildContext context) {
    final platform = Theme.of(context).platform;
    final settings = context.watch(settingsProvider.select((s) => (port: s.port, multicast: s.multicastGroup, https: s.https)));
    final labels = t.troubleshootPage;
    final network = t.settingsTab.network;
    return Scaffold(
      appBar: AppBar(title: Text(labels.title)),
      body: ResponsiveListView(
        maxWidth: 720,
        padding: transferDetailPadding,
        tabletPadding: transferWideDetailPadding,
        children: [
          SettingsSection(
            title: labels.noDiscovery.symptom,
            children: [
              _Guidance(labels.noDiscovery.solution),
              Padding(
                padding: transferDetailPadding,
                child: SelectionArea(
                  child: Wrap(
                    spacing: 24,
                    runSpacing: 12,
                    children: [
                      _NetworkValue(network.port, settings.port.toString()),
                      _NetworkValue(network.multicastGroup, settings.multicast),
                      _NetworkValue(network.encryption, settings.https ? t.general.on : t.general.off),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SettingsSection(title: labels.noConnection.symptom, children: [_Guidance(labels.noConnection.solution)]),
          if (platform.isKazeDesktop)
            _FirewallSection(
              // A changed port requires a fresh review, including during a pending request.
              key: ValueKey((platform, settings.port)),
              port: settings.port,
              openSettings: actions.openFirewall()[platform],
              allowPort: actions.allowPort(settings.port)[platform],
            ),
        ],
      ),
    );
  }
}

class _NetworkValue extends StatelessWidget {
  const _NetworkValue(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(label, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        Text(value, style: theme.textTheme.titleMediumEmphasized),
      ],
    );
  }
}

class _Guidance extends StatelessWidget {
  const _Guidance(this.message, {this.action});

  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: transferDetailPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Text(message, style: Theme.of(context).textTheme.bodyLarge),
          ?action,
        ],
      ),
    );
  }
}

enum _FirewallTask { settings, allow }

class _FirewallSection extends StatefulWidget {
  const _FirewallSection({required this.port, required this.openSettings, required this.allowPort, super.key});

  final int port;
  final TroubleshootAction? openSettings;
  final TroubleshootAction? allowPort;

  @override
  State<_FirewallSection> createState() => _FirewallSectionState();
}

class _FirewallSectionState extends State<_FirewallSection> {
  bool _expanded = false;
  _FirewallTask? _pending;
  _FirewallTask? _failed;

  Future<void> _run(_FirewallTask task, TroubleshootAction action) async {
    if (!mounted || _pending != null || ModalRoute.isCurrentOf(context) != true) return;
    if (task == _FirewallTask.allow && (!_expanded || context.ref.read(settingsProvider).port != widget.port)) return;
    setState(() {
      _pending = task;
      _failed = null;
    });
    try {
      await action.runFix();
    } catch (error, stack) {
      Logger('Troubleshoot').warning('Could not start firewall action: ${task.name}', error, stack);
      if (mounted) _failed = task;
    } finally {
      if (mounted) setState(() => _pending = null);
    }
  }

  Widget _action(_FirewallTask task, TroubleshootAction action, String label) {
    final onPressed = _pending == null ? () => _run(task, action) : null;
    final content = LoadingContent.action(
      busy: _pending == task,
      semanticsLabel: label,
      content: Text(label, textAlign: TextAlign.center),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (task == _FirewallTask.settings)
          FilledButton.tonal(onPressed: onPressed, child: content)
        else
          FilledButton(onPressed: onPressed, child: content),
        if (_failed == task) TransferNotice(message: t.troubleshootPage.firewall.failed),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final labels = t.troubleshootPage.firewall;
    final openSettings = widget.openSettings;
    final allow = widget.allowPort;
    final commands = allow?.commands;
    return SettingsSection(
      title: labels.symptom,
      children: [
        _Guidance(
          labels.solution(port: widget.port),
          action: openSettings == null ? null : _action(_FirewallTask.settings, openSettings, labels.openFirewall),
        ),
        if (allow != null && commands != null && commands.isNotEmpty)
          SettingsDisclosure(
            icon: Symbols.terminal_rounded,
            title: labels.preview,
            expanded: _expanded,
            onChanged: (value) => setState(() => _expanded = value),
            childrenPadding: transferDetailPadding.copyWith(top: 0),
            children: [
              Text(labels.confirm(port: widget.port)),
              const SizedBox(height: 12),
              SelectionArea(
                child: Text(
                  commands.join('\n\n'),
                  textDirection: TextDirection.ltr,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontFamily: 'Consolas'),
                ),
              ),
              const SizedBox(height: 16),
              _action(_FirewallTask.allow, allow, t.troubleshootPage.fixButton),
            ],
          ),
      ],
    );
  }
}
