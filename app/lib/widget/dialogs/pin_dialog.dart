import 'dart:async';

import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/list_tile/device_list_tile.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nanoid2/nanoid2.dart';

class PinDialog extends StatefulWidget {
  final String? pin;
  final bool showInvalidPin;
  final bool obscureText;
  final bool generateRandom;
  final Device? recipient;
  final String? nickname;
  final bool closeWhenCurrent;

  const PinDialog({
    this.pin,
    required this.obscureText,
    this.showInvalidPin = false,
    this.generateRandom = false,
    this.recipient,
    this.nickname,
    this.closeWhenCurrent = false,
    super.key,
  });

  @override
  State<PinDialog> createState() => _PinDialogState();
}

class _PinDialogState extends State<PinDialog> {
  final _textController = TextEditingController();
  final _fieldKey = GlobalKey<FormFieldState<String>>();
  late bool _showError = widget.showInvalidPin;
  (Size, double, double)? _viewport;

  @override
  void initState() {
    super.initState();
    _textController.text = widget.pin ?? (widget.generateRandom ? nanoid(alphabet: Alphabet.noDoppelganger, length: 6) : '');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_showError) return;
    final viewport = (MediaQuery.sizeOf(context), MediaQuery.viewInsetsOf(context).bottom, MediaQuery.textScalerOf(context).scale(16));
    if (_viewport == viewport) return;
    _viewport = viewport;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final field = _fieldKey.currentContext;
      if (field == null || !_showError || !TransferSteps.isCurrent(field)) return;
      unawaited(Scrollable.ensureVisible(field, alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd));
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!mounted || widget.closeWhenCurrent || _textController.text.isEmpty) return;
    TransferSteps.finish(context, _textController.text);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scale = MediaQuery.textScalerOf(context);
    final window = MediaQuery.sizeOf(context);
    final compact = window.shortestSide < 380 && scale.scale(16) > 22;
    final peer = widget.recipient;
    final name = peer == null ? null : deviceLabel(peer, widget.nickname);
    final detail = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    return TransferForm(
      constraints: TransferForm.deviceConstraints(context),
      closeWhenCurrent: widget.closeWhenCurrent,
      title: Text(widget.obscureText ? t.dialogs.pin.title : t.dialogs.pin.setTitle),
      description: !widget.obscureText
          ? Text(
              widget.generateRandom ? t.dialogs.pin.webHint : t.dialogs.pin.receiveHint,
              style: detail,
            )
          : peer == null || name == null
          ? null
          : Row(
              spacing: 12,
              children: [
                if (!compact) DeviceAvatar(device: peer),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        compact ? name : t.sendTab.sendTo(device: name),
                        semanticsLabel: compact ? t.sendTab.sendTo(device: name) : null,
                        style: theme.textTheme.bodyLargeEmphasized,
                      ),
                      if (peer.ip case final ip?) Text(ip, textDirection: TextDirection.ltr, style: detail),
                    ],
                  ),
                ),
              ],
            ),
      content: Semantics(
        label: t.dialogs.pin.field,
        child: TextFormField(
          key: _fieldKey,
          controller: _textController,
          autofocus: true,
          obscureText: widget.obscureText,
          autocorrect: false,
          enableIMEPersonalizedLearning: false,
          smartDashesType: SmartDashesType.disabled,
          smartQuotesType: SmartQuotesType.disabled,
          textInputAction: TextInputAction.done,
          // The editable caret is above the supporting text. Reveal both
          // after rejection, including when the error wraps at large type.
          scrollPadding: const EdgeInsets.all(20).copyWith(bottom: _showError ? 24 + scale.scale(48) : 20),
          decoration: InputDecoration(errorText: _showError ? t.dialogs.pin.retry : null, errorMaxLines: 5),
          onChanged: (_) {
            if (_showError) setState(() => _showError = false);
          },
          onEditingComplete: _submit,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => TransferSteps.finish(context),
          child: Text(t.general.cancel),
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _textController,
          builder: (context, value, child) => FilledButton(
            onPressed: value.text.isEmpty ? null : _submit,
            child: Text(t.general.confirm),
          ),
        ),
      ],
    );
  }
}
