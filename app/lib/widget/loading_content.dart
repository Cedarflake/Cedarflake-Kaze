import 'dart:async';

import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

const loadingDelay = Duration(milliseconds: 500);

/// A null child means work is pending. Keep the old layout during quick
/// refreshes, but never allow interaction with links that are being replaced.
class LoadingContent extends StatefulWidget {
  const LoadingContent({this.child, this.label, this.semanticsLabel, this.shrinkWrap = false, super.key}) : _buttonChild = null, _contained = false;

  const LoadingContent.action({required bool busy, required Widget content, required this.semanticsLabel, super.key})
    : child = busy ? null : content,
      shrinkWrap = false,
      _buttonChild = content,
      label = null,
      _contained = false;

  const LoadingContent.overlay({required this.semanticsLabel, super.key})
    : child = null,
      label = null,
      _buttonChild = null,
      _contained = true,
      shrinkWrap = false;

  final Widget? _buttonChild;
  final bool _contained;

  final bool shrinkWrap;
  final Widget? child;
  final String? label;
  final String? semanticsLabel;

  @override
  State<LoadingContent> createState() => _LoadingContentState();
}

class _LoadingContentState extends State<LoadingContent> {
  Timer? _timer;
  Widget? _content;
  bool _showIndicator = false;

  @override
  void initState() {
    super.initState();
    _update();
  }

  @override
  void didUpdateWidget(LoadingContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.child != null || widget.child != null) _update();
  }

  void _update() {
    _timer?.cancel();
    if (widget.child == null) {
      _timer = Timer(
        loadingDelay,
        () => setState(() {
          _content = null;
          _showIndicator = true;
        }),
      );
    } else {
      _content = widget.child;
      _showIndicator = false;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pending = widget.child == null;
    final reduced = KazeMotion.reduced(context);
    final theme = Theme.of(context);
    final button = widget._buttonChild;
    if (button != null) {
      // Keep the button's footprint, but expose only the current label to accessibility.
      return Stack(
        alignment: Alignment.center,
        children: [
          Visibility(visible: !_showIndicator, maintainState: true, maintainAnimation: true, maintainSize: true, child: button),
          if (_showIndicator)
            Positioned.fill(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: reduced
                    ? Icon(Symbols.hourglass_empty_rounded, size: 18, color: theme.colorScheme.primary, semanticLabel: widget.semanticsLabel)
                    : CircularProgressIndicator(
                        constraints: const BoxConstraints.tightFor(width: 18, height: 18),
                        strokeWidth: 2,
                        padding: EdgeInsets.zero,
                        semanticsLabel: widget.semanticsLabel,
                      ),
              ),
            ),
        ],
      );
    }
    return AnimatedSwitcher(
      duration: reduced ? Duration.zero : Durations.medium1,
      reverseDuration: reduced ? Duration.zero : Durations.short3,
      switchInCurve: KazeMotion.effects,
      switchOutCurve: KazeMotion.quickEffects,
      child: _showIndicator
          ? Center(
              heightFactor: widget.shrinkWrap ? 1 : null,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TickerMode(
                    enabled: !reduced,
                    child: widget._contained
                        ? LoadingIndicator.contained(semanticsLabel: widget.semanticsLabel)
                        : LoadingIndicator(semanticsLabel: widget.semanticsLabel),
                  ),
                  if (widget.label != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      widget.label!,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ],
                ],
              ),
            )
          : _content == null
          ? null
          : ExcludeFocus(
              excluding: pending,
              child: ExcludeSemantics(
                excluding: pending,
                child: AbsorbPointer(absorbing: pending, child: _content),
              ),
            ),
    );
  }
}
