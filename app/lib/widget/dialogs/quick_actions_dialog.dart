import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/provider/selection/selected_receiving_files_provider.dart';
import 'package:localsend_app/util/native/filename_policy.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/tv_focus_ring.dart';
import 'package:localsend_isolates/util/file_path_helper.dart';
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
  late final _names = ref.read(selectedReceivingFilesProvider).values;
  late final _sortedFirst = _names.reduce((a, b) => a.compareTo(b) < 0 ? a : b);

  bool get _isValid => _prefix.isEmpty || (_prefix == _prefix.fileName && isAllowedFilename(_prefix));

  @override
  Widget build(BuildContext context) {
    final counter = _action == _QuickAction.counter;
    final number = _padZero ? '1'.padLeft(_names.length.toString().length, '0') : '1';
    final first = _names.isEmpty
        ? null
        : counter && _sortBeforehand
        ? _sortedFirst
        : _names.first;
    final example = first?.withFileNameKeepExtension(counter ? '$_prefix$number' : _randomUuid);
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

    return TransferForm(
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
            if (example != null && (!counter || _isValid))
              Text(
                '${t.general.example}: $example',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => TransferSteps.finish(context),
          child: Text(t.general.cancel),
        ),
        FilledButton(
          onPressed: counter && !_isValid
              ? null
              : () {
                  if (!TransferSteps.isCurrent(context)) return;
                  if (widget.canApply?.call() == false) {
                    TransferSteps.finish(context);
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
                  TransferSteps.finish(context);
                },
          child: Text(t.general.confirm),
        ),
      ],
    );
  }
}
