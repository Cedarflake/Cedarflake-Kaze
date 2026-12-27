import 'dart:async';

import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/ui/clipboard.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

/// Keep feedback inside the menu or sheet that owns the displayed value.
class InlineCopy extends StatefulWidget {
  InlineCopy({required String value, required Widget Function(Widget copyButton) builder, String? tooltip, Key? key})
    : this.withFeedback(
        key: key,
        value: value,
        tooltip: tooltip,
        builder: (button, feedback) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            builder(button),
            if (feedback != null) Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: feedback),
          ],
        ),
      );

  const InlineCopy.withFeedback({required this.value, required this.builder, this.tooltip, super.key});

  final String value;
  final String? tooltip;
  final Widget Function(Widget copyButton, Widget? feedback) builder;

  @override
  State<InlineCopy> createState() => _InlineCopyState();
}

class _InlineCopyState extends State<InlineCopy> {
  Future<bool>? _pending;
  Timer? _reset;
  bool? _copied;

  @override
  void didUpdateWidget(InlineCopy oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value == widget.value) return;
    _reset?.cancel();
    _pending = null;
    _copied = null;
  }

  @override
  void dispose() {
    _reset?.cancel();
    super.dispose();
  }

  Future<void> _copy() async {
    if (_pending != null) return;
    final pending = tryCopyText(widget.value);
    setState(() {
      _pending = pending;
    });
    final copied = await pending;
    // A network switch can replace an address and later bring the same one back.
    if (!mounted || !identical(_pending, pending)) return;
    _reset?.cancel();
    setState(() {
      _pending = null;
      _copied = copied;
    });
    if (copied) _reset = Timer(const Duration(seconds: 2), () => setState(() => _copied = null));
  }

  @override
  Widget build(BuildContext context) {
    final success = _copied == true;
    final tooltip = widget.tooltip ?? t.general.copy;
    final button = Semantics(
      liveRegion: success,
      label: success ? t.general.copiedToClipboard : null,
      child: IconButton(
        tooltip: tooltip,
        style: IconButton.styleFrom(minimumSize: const Size.square(kMinInteractiveDimension), visualDensity: VisualDensity.standard),
        onPressed: _copy,
        icon: LoadingContent.action(
          key: ValueKey(widget.value),
          busy: _pending != null,
          semanticsLabel: tooltip,
          content: AnimatedSwitcher(
            duration: KazeMotion.reduced(context) ? Duration.zero : Durations.short4,
            switchInCurve: KazeMotion.quickEffects,
            child: Icon(
              success ? Symbols.check_rounded : Symbols.content_copy_rounded,
              key: ValueKey(success),
              color: success ? Theme.of(context).colorScheme.primary : null,
              size: 20,
            ),
          ),
        ),
      ),
    );
    return widget.builder(button, _copied == false ? TransferNotice(message: t.failures.copy) : null);
  }
}
