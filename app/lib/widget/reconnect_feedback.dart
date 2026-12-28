import 'dart:async';

import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/util/ui/transfer_feedback.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

typedef ReconnectMessage = ({String title, String compact, String hint});

/// One feedback lifetime per visible recipient list, independent of row recycling.
class ReconnectFeedback extends StatefulWidget {
  const ReconnectFeedback({required this.enabled, required this.child, this.aboveActions = false, this.inline = false, super.key});

  final bool enabled;
  final Widget child;
  final bool aboveActions;
  final bool inline;

  static ReconnectMessage? statusOf(BuildContext context) => context.dependOnInheritedWidgetOfExactType<_InlineFeedback>()?.notifier?.value;

  static void retrying(BuildContext context, Iterable<FavoriteDevice> devices) {
    final state = context.findAncestorStateOfType<_ReconnectFeedbackState>();
    if (state == null || state._showing) return;
    for (final device in devices) {
      state._failures.remove(device);
    }
    if (state._failures.isEmpty) state._debounce?.cancel();
  }

  static void report(BuildContext context, Map<FavoriteDevice, TransferIssue> failures) {
    if (failures.isEmpty) return;
    context.findAncestorStateOfType<_ReconnectFeedbackState>()?._report(failures);
  }

  @override
  State<ReconnectFeedback> createState() => _ReconnectFeedbackState();
}

class _InlineFeedback extends InheritedNotifier<ValueNotifier<ReconnectMessage?>> {
  const _InlineFeedback({required super.notifier, required super.child});
}

class _ReconnectFeedbackState extends State<ReconnectFeedback> {
  final _failures = <FavoriteDevice, TransferIssue>{};
  final _feedback = ValueNotifier<ReconnectMessage?>(null);
  final _contentKey = GlobalKey();
  Timer? _debounce;
  Timer? _expiry;
  bool Function()? _sameNetwork;
  ScaffoldFeatureController<SnackBar, SnackBarClosedReason>? _notice;

  bool get _showing => _notice != null || _expiry != null;

  void _report(Map<FavoriteDevice, TransferIssue> failures) {
    if (_sameNetwork?.call() == false) _failures.clear();
    _sameNetwork = context.notifier(nearbyDevicesProvider).captureNetwork();
    for (final entry in failures.entries) {
      if (_failures[entry.key] != TransferIssue.identity) _failures[entry.key] = entry.value;
    }
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _publish);
  }

  void _prune() {
    if (!widget.enabled || _sameNetwork?.call() != true || !TransferSteps.isCurrent(context) || !TickerMode.valuesOf(context).enabled) {
      _failures.clear();
      return;
    }
    final saved = context.read(favoritesProvider).toSet();
    final online = context.read(nearbyDevicesProvider).devices;
    _failures.removeWhere((device, _) => !saved.contains(device) || online.containsKey(device.fingerprint));
  }

  ReconnectMessage _message() {
    final priority = _failures.entries.where((e) => e.value == TransferIssue.identity).firstOrNull;
    final entry = priority ?? _failures.entries.first;
    final feedback = entry.value.feedback;
    final failed = t.deviceDetailsPage.channels.failed;
    if (_failures.length > 1 && priority == null) {
      return (
        title: t.favoriteDevices.reconnectFailed(n: _failures.length),
        compact: '$failed (${_failures.length})',
        hint: feedback.hint,
      );
    }
    final name = context.read(deviceNicknamesProvider)[entry.key.fingerprint] ?? entry.key.alias;
    return (
      title: '${feedback.title} · $name',
      compact: priority != null ? feedback.title : '$failed · $name',
      hint: feedback.hint,
    );
  }

  void _publish() {
    _debounce = null;
    if (!mounted) return;
    _prune();
    if (_failures.isEmpty) {
      _dismiss();
      return;
    }
    final message = _message();
    _feedback.value = message;
    // Late results update the same notice without extending its lifetime.
    if (_showing) return;
    if (widget.inline) {
      _expiry = Timer(const Duration(seconds: 4), _dismiss);
      return;
    }
    final notice = _notice = context.showSnackBarContent(
      ValueListenableBuilder(
        key: _contentKey,
        valueListenable: _feedback,
        builder: (_, value, _) {
          final current = value ?? message;
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(current.title, maxLines: 2, overflow: TextOverflow.ellipsis),
              Text(current.hint, maxLines: 2, overflow: TextOverflow.ellipsis),
            ],
          );
        },
      ),
      preserveAction: true,
      margin: widget.aboveActions ? const EdgeInsets.only(bottom: 88) : null,
    );
    if (notice == null) {
      _dismiss();
      return;
    }
    unawaited(
      notice.closed.then((_) {
        if (identical(_notice, notice)) {
          _notice = null;
          if (mounted) _dismiss();
        }
      }),
    );
  }

  void _dismiss() {
    _debounce?.cancel();
    _debounce = null;
    _failures.clear();
    final notice = _notice;
    _notice = null;
    _expiry?.cancel();
    _expiry = null;
    if (widget.inline) _feedback.value = null;
    if (_contentKey.currentContext != null) notice?.close();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _expiry?.cancel();
    if (_notice != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_contentKey.currentContext != null) _notice?.close();
      });
    }
    _feedback.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_failures.isNotEmpty) {
      final previous = _failures.length;
      _prune();
      if (previous != _failures.length) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          if (_failures.isEmpty) {
            _dismiss();
          } else if (_showing) {
            _feedback.value = _message();
          }
        });
      }
    }
    return widget.inline ? _InlineFeedback(notifier: _feedback, child: widget.child) : widget.child;
  }
}
