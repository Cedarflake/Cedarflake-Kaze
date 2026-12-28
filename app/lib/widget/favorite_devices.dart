import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/peer_registration_provider.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/transfer_feedback.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/favorite_delete_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_edit_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/list_tile/device_list_tile.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/recipient_strip.dart';
import 'package:localsend_app/widget/reconnect_feedback.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/constants.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

class DeviceGroupLabel extends StatelessWidget {
  const DeviceGroupLabel(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      header: true,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 12, 4),
        child: Text(title, style: theme.textTheme.labelLargeEmphasized?.copyWith(color: theme.colorScheme.primary)),
      ),
    );
  }
}

/// The star stays on the same axis. A fading tile must not remain a second
/// hit target or participate in a route's hero transition.
class FavoritePresence extends StatelessWidget {
  const FavoritePresence({required this.online, required this.child, super.key});

  final bool online;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (KazeMotion.reduced(context)) return child;
    return AnimatedSwitcher(
      duration: Durations.short4,
      switchInCurve: KazeMotion.quickEffects,
      switchOutCurve: KazeMotion.quickEffects.flipped,
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.topCenter,
        children: [
          for (final outgoing in previous)
            ExcludeSemantics(
              child: ExcludeFocus(
                child: IgnorePointer(child: HeroMode(enabled: false, child: outgoing)),
              ),
            ),
          ?current,
        ],
      ),
      child: KeyedSubtree(key: ValueKey(online), child: child),
    );
  }
}

Future<TransferIssue?> _reconnectFavorite(BuildContext context, FavoriteDevice saved, bool Function() active) async {
  final sameNetwork = context.notifier(nearbyDevicesProvider).captureNetwork();
  bool current() =>
      context.mounted &&
      sameNetwork() &&
      active() &&
      TransferSteps.isCurrent(context) &&
      context.read(favoritesProvider).contains(saved) &&
      !context.read(nearbyDevicesProvider).devices.containsKey(saved.fingerprint);
  if (!current()) return null;
  if (saved.fingerprint.trim().isEmpty) return TransferIssue.identity;
  try {
    final peer = await context.read(peerRegistrationProvider).connectFavorite(saved);
    // Never replace a newer address that discovery confirmed in the meantime.
    if (!context.mounted || !current()) return null;
    if (peer.fingerprint != saved.fingerprint || peer.ip == null || peer.ip!.isEmpty) return TransferIssue.identity;
    context.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(peer));
    return null;
  } catch (error) {
    return current() ? TransferIssue.identify(error, fallback: TransferIssue.address) : null;
  }
}

class SavedDeviceRow extends StatefulWidget {
  const SavedDeviceRow({required this.favorite, required this.enabled, this.remembered = false, this.compact = false, super.key});

  final FavoriteDevice favorite;
  final bool enabled;
  final bool remembered;
  final bool compact;

  @override
  State<SavedDeviceRow> createState() => _SavedDeviceRowState();
}

class _SavedDeviceRowState extends State<SavedDeviceRow> {
  bool _connecting = false;

  Future<void> _connect() async {
    if (_connecting || !widget.enabled || !TransferSteps.isCurrent(context)) return;
    final saved = widget.favorite;
    if (context.read(nearbyDevicesProvider).devices.containsKey(saved.fingerprint)) return;
    ReconnectFeedback.retrying(context, [saved]);
    setState(() => _connecting = true);
    final issue = await _reconnectFavorite(context, saved, () => widget.favorite == saved && widget.enabled);
    if (!mounted) return;
    setState(() => _connecting = false);
    if (issue != null && widget.enabled && widget.favorite == saved) {
      ReconnectFeedback.report(context, {saved: issue});
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final saved = widget.favorite;
    final nickname = context.watch(deviceNicknamesProvider.select((names) => names[saved.fingerprint]));
    final label = widget.compact || nickname == null || nickname == saved.alias
        ? nickname ?? saved.alias
        : t.deviceDetailsPage.nameWithNickname(nickname: nickname, name: saved.alias);
    final address = deviceAddress(saved.ip, saved.port, defaultPort);
    final remembered = widget.remembered;
    final enabled = widget.enabled && !_connecting;
    final desktop = theme.platform.isKazeDesktop;
    final actionStyle = desktop
        ? IconButton.styleFrom(fixedSize: const Size.square(40), padding: EdgeInsets.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap)
        : null;
    final state = _connecting ? t.sendTab.connecting : t.favoriteDevices.missing;
    final reconnect = IconButton(
      style: actionStyle,
      tooltip: t.favoriteDevices.reconnect,
      onPressed: enabled ? _connect : null,
      icon: LoadingContent.action(
        busy: _connecting,
        semanticsLabel: t.sendTab.connecting,
        content: const Icon(Symbols.refresh_rounded),
      ),
    );
    final trailing = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.compact && !remembered) reconnect,
        if (!widget.compact) DeviceFavoriteButton.saved(style: actionStyle, onTap: enabled ? () => removeDeviceFavorite(context, saved) : null),
        IconButton(
          style: actionStyle,
          icon: const Icon(Symbols.edit_rounded),
          tooltip: t.dialogs.favoriteEditDialog.titleEdit,
          onPressed: enabled ? () => openTransferPanel<void>(context, FavoriteEditDialog(favorite: saved)) : null,
        ),
        if (remembered)
          Tooltip(
            message: t.favoriteDevices.remembered,
            child: Checkbox(
              materialTapTargetSize: desktop ? MaterialTapTargetSize.shrinkWrap : MaterialTapTargetSize.padded,
              visualDensity: VisualDensity.standard,
              shape: const CircleBorder(),
              markInsets: const EdgeInsets.all(2),
              value: true,
              semanticLabel: t.favoriteDevices.remembered,
              fillColor: WidgetStatePropertyAll(colors.onSurface.withValues(alpha: .35)),
              checkColor: colors.surface,
              onChanged: null,
            ),
          )
        else if (!widget.compact)
          reconnect,
      ],
    );
    final stacked = !widget.compact && WorkspaceSurface.hasLargeText(context);
    return Material(
      color: Colors.transparent,
      child: ListTile(
        key: ValueKey('reconnect-${saved.id}'),
        onTap: enabled ? _connect : null,
        contentPadding: EdgeInsetsDirectional.only(start: 12, end: widget.compact ? 0 : 8),
        horizontalTitleGap: widget.compact ? 12 : 8,
        shape: transferTileShape,
        minTileHeight: widget.compact ? 64 : 72,
        titleAlignment: stacked ? ListTileTitleAlignment.top : ListTileTitleAlignment.center,
        leading: const TransferEmblem(icon: Symbols.devices_off_rounded, muted: true),
        title: Tooltip(
          message: [label, address, t.favoriteDevices.reconnect].join('\n'),
          excludeFromSemantics: true,
          child: Text(
            label,
            style: theme.textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        subtitle: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (remembered && !_connecting)
              Text.rich(
                TextSpan(
                  text: '$state · ',
                  children: [
                    TextSpan(
                      text: t.favoriteDevices.reconnect,
                      style: TextStyle(color: colors.primary),
                    ),
                  ],
                ),
                style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                maxLines: stacked ? 2 : 1,
                overflow: TextOverflow.ellipsis,
              )
            else if (widget.compact || _connecting)
              Text(
                state,
                style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )
            else
              LayoutBuilder(
                builder: (context, space) {
                  final style = theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant);
                  final caption = '$state · $address';
                  final painter = TextPainter(
                    text: TextSpan(text: caption, style: style),
                    maxLines: 1,
                    textDirection: Directionality.of(context),
                    textScaler: MediaQuery.textScalerOf(context),
                  )..layout(maxWidth: space.maxWidth);
                  final fits = !painter.didExceedMaxLines;
                  painter.dispose();
                  return Text(fits ? caption : state, style: style, maxLines: 1, overflow: TextOverflow.ellipsis);
                },
              ),
            if (stacked) Align(alignment: AlignmentDirectional.centerEnd, child: trailing),
          ],
        ),
        trailing: stacked ? null : trailing,
      ),
    );
  }
}

class UnavailableFavorites extends StatefulWidget {
  const UnavailableFavorites({required this.favorites, required this.wasSelected, required this.enabled, this.initiallyExpanded = false, super.key});

  final List<FavoriteDevice> favorites;
  final bool Function(String fingerprint) wasSelected;
  final bool enabled;
  final bool initiallyExpanded;

  @override
  State<UnavailableFavorites> createState() => _UnavailableFavoritesState();
}

class _UnavailableFavoritesState extends State<UnavailableFavorites> {
  late bool _expanded = widget.initiallyExpanded;
  bool _busy = false;
  FavoriteDevice? _individual;

  Future<void> _refresh([FavoriteDevice? target]) async {
    if (_busy || !widget.enabled || !TransferSteps.isCurrent(context)) return;
    final pending = target == null ? widget.favorites : [target];
    ReconnectFeedback.retrying(context, pending);
    final failures = <FavoriteDevice, TransferIssue>{};
    setState(() {
      _busy = true;
      _individual = target;
    });
    final sameNetwork = context.notifier(nearbyDevicesProvider).captureNetwork();
    bool current() => mounted && sameNetwork() && widget.enabled && TransferSteps.isCurrent(context);
    try {
      // Bound simultaneous lookups, rechecking each queued address before use.
      for (var i = 0; i < pending.length && current(); i += 3) {
        final results = await Future.wait(
          pending.skip(i).take(3).map((entry) async {
            final issue = await _reconnectFavorite(context, entry, () => widget.enabled && widget.favorites.contains(entry));
            return (device: entry, issue: issue);
          }),
        );
        if (!current()) return;
        for (final result in results) {
          if (result.issue case final issue?) {
            failures[result.device] = issue;
          }
        }
      }
      if (mounted && current()) ReconnectFeedback.report(context, failures);
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
          _individual = null;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.favorites.isEmpty) return const SizedBox.shrink();
    final names = context.watch(deviceNicknamesProvider);
    final enabled = widget.enabled && !_busy;
    final labels = t.favoriteDevices;
    final status = ReconnectFeedback.statusOf(context);
    final summary = labels.offlineGroup(n: widget.favorites.length);
    final desktop = Theme.of(context).platform.isKazeDesktop;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Semantics(
                expanded: _expanded,
                liveRegion: status != null,
                child: TextButton.icon(
                  key: const ValueKey('show-unavailable-favorites'),
                  style: TextButton.styleFrom(
                    alignment: AlignmentDirectional.centerStart,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    foregroundColor: status == null ? null : Theme.of(context).colorScheme.error,
                  ),
                  onPressed: () => setState(() => _expanded = !_expanded),
                  iconAlignment: IconAlignment.end,
                  icon: DisclosureArrow(expanded: _expanded, size: 20),
                  label: _ReconnectLabel(summary: summary, status: status),
                ),
              ),
            ),
            IconButton(
              key: const ValueKey('refresh-unavailable-favorites'),
              tooltip: labels.refresh,
              onPressed: enabled ? () => _refresh() : null,
              icon: LoadingContent.action(
                busy: _busy && (_individual == null || !_expanded),
                semanticsLabel: t.sendTab.scanning,
                content: const Icon(Symbols.refresh_rounded),
              ),
            ),
          ],
        ),
        KazeAnimatedSize(
          alignment: Alignment.topCenter,
          child: _expanded
              ? RecipientAvatarList(
                  key: const ValueKey('offline-recipient-strip'),
                  count: widget.favorites.length,
                  compact: true,
                  desktop: desktop,
                  itemBuilder: (context, index) {
                    final entry = widget.favorites[index];
                    final remembered = widget.wasSelected(entry.fingerprint);
                    final alias = names[entry.fingerprint] ?? entry.alias;
                    final hint = [if (remembered) labels.remembered, labels.reconnect].join(' · ');
                    return Tooltip(
                      key: ValueKey(entry.id),
                      message: [alias, deviceAddress(entry.ip, entry.port, defaultPort), hint].join('\n'),
                      excludeFromSemantics: true,
                      child: RecipientAvatarButton(
                        key: ValueKey('reconnect-${entry.id}'),
                        alias: alias,
                        active: remembered,
                        reconnectHint: hint,
                        onPressed: enabled ? () => _refresh(entry) : null,
                        avatar: LoadingContent.action(
                          busy: _individual == entry,
                          semanticsLabel: t.sendTab.connecting,
                          content: const TransferEmblem(icon: Symbols.devices_off_rounded, muted: true),
                        ),
                      ),
                    );
                  },
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}

class _ReconnectLabel extends StatelessWidget {
  const _ReconnectLabel({required this.summary, required this.status});
  final String summary;
  final ReconnectMessage? status;

  Widget _fit(BuildContext context, BoxConstraints bounds, ReconnectMessage notice) {
    final painter = TextPainter(
      text: TextSpan(text: notice.title, style: DefaultTextStyle.of(context).style),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout(maxWidth: bounds.maxWidth);
    final fits = painter.height <= bounds.maxHeight + .5;
    final lines = (bounds.maxHeight / painter.preferredLineHeight).round().clamp(1, 4);
    final wrap = lines > 1 && painter.height > painter.preferredLineHeight * 1.5;
    painter.dispose();
    final text = fits ? notice.title : notice.compact;
    return Text(wrap ? text.replaceFirst(' · ', '\n') : text, maxLines: lines, overflow: TextOverflow.ellipsis);
  }

  @override
  Widget build(BuildContext context) {
    final notice = status;
    final duration = KazeMotion.reduced(context) ? Duration.zero : Durations.short4;
    final details = notice == null ? '' : '${notice.title}\n${notice.hint}';
    return Tooltip(
      message: details,
      excludeFromSemantics: true,
      child: Semantics(
        label: notice == null ? summary : '$details\n$summary',
        excludeSemantics: true,
        // Reserve the normal label's size even when the feedback is longer.
        child: Stack(
          children: [
            AnimatedOpacity(opacity: notice == null ? 1 : 0, duration: duration, child: Text(summary)),
            Positioned.fill(
              child: AnimatedSwitcher(
                duration: duration,
                switchInCurve: KazeMotion.quickEffects,
                switchOutCurve: KazeMotion.quickEffects.flipped,
                layoutBuilder: (child, previous) => Stack(alignment: AlignmentDirectional.centerStart, children: [...previous, ?child]),
                child: notice == null ? null : LayoutBuilder(key: ValueKey(notice), builder: (context, bounds) => _fit(context, bounds, notice)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
