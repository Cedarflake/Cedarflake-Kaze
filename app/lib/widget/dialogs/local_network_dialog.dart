import 'dart:async';

import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

class LocalNetworkDialog extends StatefulWidget {
  const LocalNetworkDialog({required this.openSettings, super.key});

  /// The platform reports whether it opened Settings, not the permission decision.
  final Future<bool> Function() openSettings;

  @override
  State<LocalNetworkDialog> createState() => _LocalNetworkDialogState();
}

class _LocalNetworkDialogState extends State<LocalNetworkDialog> {
  final _notice = GlobalKey();
  bool _opening = false;
  bool _failed = false;

  Future<void> _openSettings() async {
    if (_opening || !mounted || !TransferSteps.isCurrent(context)) return;
    setState(() => _opening = true);
    var opened = false;
    try {
      opened = await widget.openSettings();
    } catch (error, stack) {
      Logger('LocalNetworkDialog').warning('Could not open app settings', error, stack);
    }
    if (!mounted || ModalRoute.of(context)?.isActive != true) return;
    setState(() {
      _opening = false;
      _failed = !opened;
    });
    if (!opened) {
      // Large text can leave only the heading visible above the pinned actions.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final notice = _notice.currentContext;
        if (notice == null || !TransferSteps.isCurrent(notice)) return;
        unawaited(Scrollable.ensureVisible(notice, duration: KazeMotion.reduced(notice) ? Duration.zero : Durations.short4));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final labels = t.dialogs.localNetworkUnauthorized;
    return TransferForm(
      constraints: TransferForm.deviceConstraints(context),
      title: Text(labels.title),
      content: _failed
          ? TransferNotice(key: _notice, message: labels.openFailed)
          : Text(labels.description, style: Theme.of(context).textTheme.bodyLarge),
      actions: [
        TextButton(onPressed: () => TransferSteps.finish(context), child: Text(t.general.close)),
        FilledButton(
          onPressed: _opening ? null : _openSettings,
          child: LoadingContent.action(
            busy: _opening,
            semanticsLabel: labels.gotoSettings,
            content: Text(labels.gotoSettings, textAlign: TextAlign.center),
          ),
        ),
      ],
    );
  }
}
