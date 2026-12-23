import 'dart:async';

import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:material_ui/material_ui.dart';

const loadingDelay = Duration(milliseconds: 500);

/// A null child means work is pending. Keep the old layout during quick
/// refreshes, but never allow interaction with links that are being replaced.
class LoadingContent extends StatefulWidget {
  const LoadingContent({this.child, this.label, this.semanticsLabel, super.key});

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
    return AnimatedSwitcher(
      duration: reduced ? Duration.zero : Durations.medium1,
      reverseDuration: reduced ? Duration.zero : Durations.short3,
      switchInCurve: KazeMotion.effects,
      switchOutCurve: KazeMotion.quickEffects,
      child: _showIndicator
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TickerMode(
                    enabled: !reduced,
                    child: LoadingIndicator(semanticsLabel: widget.semanticsLabel),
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
