import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/provider/selection/selected_receiving_files_provider.dart';
import 'package:localsend_app/util/native/filename_policy.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/tv_focus_ring.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:uuid/uuid.dart';

enum _QuickAction {
  counter,
  random;

  String get label {
    switch (this) {
      case _QuickAction.counter:
        return t.dialogs.quickActions.counter;
      case _QuickAction.random:
        return t.dialogs.quickActions.random;
    }
  }
}

class QuickActionsDialog extends StatefulWidget {
  final bool Function()? canApply;
  const QuickActionsDialog({super.key, this.canApply});

  @override
  State<QuickActionsDialog> createState() => _QuickActionsDialogState();
}

class _QuickActionsDialogState extends State<QuickActionsDialog> with Refena {
  _QuickAction _action = _QuickAction.counter;

  // counter
  String _prefix = '';
  bool _padZero = false;
  bool _sortBeforehand = false;

  // random
  final _randomUuid = const Uuid().v4();

  bool get _isValid => _prefix.isEmpty || isAllowedFilename(_prefix);

  @override
  Widget build(BuildContext context) {
    final counter = _action == _QuickAction.counter;
    final example = counter ? '$_prefix${_padZero ? '04' : '4'}' : _randomUuid;
    Widget option(String label, bool value, ValueChanged<bool> change) => TvFocusRing.around(
      shape: transferTileShape,
      child: CheckboxListTile(
        shape: transferTileShape,
        contentPadding: EdgeInsets.zero,
        title: Text(label),
        value: value,
        onChanged: (next) => setState(() => change(next == true)),
      ),
    );

    return AlertDialog(
      scrollable: true,
      constraints: transferEditorConstraints,
      insetPadding: transferEditorInsets,
      title: Text(t.dialogs.quickActions.title),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<_QuickAction>(
              segments: [for (final mode in _QuickAction.values) ButtonSegment(value: mode, label: Text(mode.label))],
              selected: {_action},
              expandedInsets: EdgeInsets.zero,
              showSelectedIcon: MediaQuery.sizeOf(context).width >= 420,
              onSelectionChanged: (selected) => setState(() => _action = selected.single),
            ),
            const SizedBox(height: 16),
            if (counter) ...[
              TextFormField(
                initialValue: _prefix,
                autofocus: true,
                decoration: InputDecoration(
                  labelText: t.dialogs.quickActions.prefix,
                  errorText: _isValid ? null : t.sanitization.invalid,
                  errorMaxLines: 3,
                ),
                onChanged: (value) => setState(() => _prefix = value),
              ),
              const SizedBox(height: 8),
              option(t.dialogs.quickActions.padZero, _padZero, (value) => _padZero = value),
              option(t.dialogs.quickActions.sortBeforeCount, _sortBeforehand, (value) => _sortBeforehand = value),
              const SizedBox(height: 8),
            ],
            Text(
              '${t.general.example}: $example.jpg',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            if (mounted && ModalRoute.isCurrentOf(context) == true) Navigator.of(context).pop();
          },
          child: Text(t.general.cancel),
        ),
        FilledButton(
          onPressed: counter && !_isValid
              ? null
              : () {
                  if (!mounted || ModalRoute.isCurrentOf(context) != true) return;
                  final route = ModalRoute.of(context)!;
                  if (widget.canApply?.call() == false) {
                    route.navigator?.pop();
                    return;
                  }
                  switch (_action) {
                    case _QuickAction.counter:
                      ref
                          .notifier(selectedReceivingFilesProvider)
                          .applyCounter(
                            prefix: _prefix,
                            padZero: _padZero,
                            sortFirst: _sortBeforehand,
                          );
                      break;
                    case _QuickAction.random:
                      ref.notifier(selectedReceivingFilesProvider).applyRandom();
                      break;
                  }
                  if (route.isCurrent) route.navigator?.pop();
                },
          child: Text(t.general.confirm),
        ),
      ],
    );
  }
}
