// Modified by Cedarflake for Kaze: share device identity and favorite actions across layouts.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/verify_page.dart';
import 'package:localsend_app/provider/clipboard_provider.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/util/device_type_ext.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/util/system_date_time_formatter.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/util/ui/transfer_feedback.dart';
import 'package:localsend_app/widget/dialogs/favorite_delete_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_edit_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/inline_copy.dart';
import 'package:localsend_app/widget/kaze_list_item.dart';
import 'package:localsend_app/widget/list_tile/device_list_tile.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/responsive_list_view.dart';
import 'package:localsend_app/widget/settings_section.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:logging/logging.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

Future<void> toggleDeviceFavorite(BuildContext context, Device device) async {
  final ref = context.ref;
  final favorite = ref.read(favoritesProvider).findDevice(device);
  if (favorite == null) {
    await openTransferPanel<void>(context, FavoriteEditDialog(prefilledDevice: device));
    return;
  }
  final remove = await openTransferPanel<bool>(context, FavoriteDeleteDialog(favorite));
  if (remove != true || !context.mounted || ref.read(favoritesProvider).findDevice(device)?.id != favorite.id) return;
  try {
    await ref.redux(favoritesProvider).dispatchAsync(RemoveFavoriteAction(deviceFingerprint: device.fingerprint, deviceId: favorite.id));
  } catch (e, st) {
    Logger('DeviceDetails').warning('Could not remove favorite', e, st);
    if (context.mounted) context.showSnackBar(t.failures.favorite);
  }
}

class DeviceDetailsPage extends StatelessWidget {
  const DeviceDetailsPage({required this.device, super.key});
  final Device device;

  @override
  Widget build(BuildContext context) {
    // Signaling addresses are not unique by fingerprint. Only follow a LAN peer from the local list.
    final id = device.fingerprint;
    final current = device.ip != null && id.trim().isNotEmpty ? context.watch(nearbyDevicesProvider.select((state) => state.devices[id])) : device;
    final peer = current ?? device;
    return Scaffold(
      appBar: AppBar(title: Text(t.deviceDetailsPage.title)),
      body: ResponsiveListView(
        maxWidth: 960,
        padding: transferDetailPadding,
        tabletPadding: transferWideDetailPadding,
        children: [
          LayoutBuilder(
            builder: (context, bounds) {
              final wide =
                  !WorkspaceSurface.hasLargeText(context) &&
                  ((WorkspaceSurface.usesTwoPanes(context) && bounds.maxWidth >= 768) || CompactTransferColumns.fits(context, bounds.maxWidth));
              final width = wide ? bounds.maxWidth : bounds.maxWidth.clamp(0.0, 600.0);
              final identityWidth = wide ? ((width - 24) / 3).clamp(200.0, width) : width;
              return Wrap(
                alignment: WrapAlignment.center,
                spacing: 24,
                runSpacing: 20,
                children: [
                  SizedBox(
                    width: identityWidth,
                    child: _DeviceIdentity(device: peer, offline: current == null),
                  ),
                  SizedBox(
                    width: wide ? width - identityWidth - 24 : width,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: 16,
                      children: [
                        KazeListGroup(
                          children: [
                            _ClipboardSetting(device: peer, offline: current == null),
                            if (id.trim().isNotEmpty)
                              SettingsRow(
                                icon: Symbols.verified_user_rounded,
                                label: t.deviceDetailsPage.verify,
                                description: t.deviceDetailsPage.verifyHint,
                                trailing: const Icon(Symbols.chevron_right_rounded),
                                onTap: () => context.push(() => VerifyPage(fingerprint: CombinedFingerprint.load(context, id))),
                              ),
                          ],
                        ),
                        KazeListGroup(
                          children: [
                            _ConnectionDetails(device: peer, offline: current == null),
                            _ConnectionHistory(key: ValueKey(id), fingerprint: id),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _DeviceIdentity extends StatelessWidget {
  const _DeviceIdentity({required this.device, required this.offline});
  final Device device;
  final bool offline;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final nickname = context.watch(deviceNicknamesProvider.select((names) => names[device.fingerprint]));
    final favorite = context.watch(favoritesProvider).containsDevice(device);
    final largeText = WorkspaceSurface.hasLargeText(context);
    final description = [
      if (device.deviceModel?.trim().isNotEmpty == true && device.deviceModel != device.alias) device.deviceModel,
      if (offline) t.general.offline else if (device.ip != null) device.ip,
    ].join(largeText ? '\n' : ' · ');
    return Column(
      children: [
        TransferEmblem(
          icon: device.deviceType.icon,
          size: largeText || WorkspaceSurface.hasCompactHeight(context) ? 56 : 72,
          active: true,
          offline: offline,
        ),
        const SizedBox(height: 12),
        Semantics(
          header: true,
          child: SelectableText(
            deviceLabel(device, nickname),
            style: largeText ? theme.textTheme.titleLargeEmphasized : theme.textTheme.headlineSmallEmphasized,
            textAlign: TextAlign.center,
          ),
        ),
        if (description.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: SelectableText(
              description,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
        if (device.fingerprint.trim().isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 4,
            children: [
              if (favorite || (!offline && device.ip != null))
                DeviceFavoriteButton(device: device, isFavorite: favorite, onTap: () => toggleDeviceFavorite(context, device)),
              TextButton.icon(
                onPressed: () => openTransferPanel<void>(context, _NicknameEditor(device: device, nickname: nickname)),
                icon: const Icon(Symbols.edit_rounded),
                label: Text(t.deviceDetailsPage.nickname),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _NicknameEditor extends StatefulWidget {
  const _NicknameEditor({required this.device, required this.nickname});
  final Device device;
  final String? nickname;

  @override
  State<_NicknameEditor> createState() => _NicknameEditorState();
}

enum _NicknameStatus { editing, saving, failed, committed }

class _NicknameEditorState extends State<_NicknameEditor> {
  late String _value = widget.nickname ?? '';
  _NicknameStatus _status = _NicknameStatus.editing;
  bool get _busy => _status == _NicknameStatus.saving || _status == _NicknameStatus.committed;

  Future<void> _save() async {
    if (_busy || !TransferSteps.isCurrent(context)) return;
    setState(() => _status = _NicknameStatus.saving);
    try {
      await context.ref.notifier(deviceNicknamesProvider).rename(widget.device.fingerprint, _value);
    } catch (e, st) {
      Logger('DeviceDetails').warning('Could not save nickname', e, st);
      if (!mounted) return;
      setState(() => _status = _NicknameStatus.failed);
      return;
    }
    if (!mounted) return;
    if (TransferSteps.isCurrent(context)) {
      TransferSteps.finish(context);
    } else {
      setState(() => _status = _NicknameStatus.committed);
    }
  }

  @override
  Widget build(BuildContext context) => TransferForm(
    closeWhenCurrent: _status == _NicknameStatus.committed,
    constraints: TransferForm.deviceConstraints(context),
    title: Text(t.deviceDetailsPage.nickname),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextFormField(
          initialValue: _value,
          autofocus: true,
          readOnly: _busy,
          decoration: InputDecoration(hintText: widget.device.alias, helperText: t.deviceDetailsPage.nicknameHint, helperMaxLines: 4),
          onChanged: (value) => _value = value,
          onFieldSubmitted: (_) => _save(),
        ),
        if (_status == _NicknameStatus.failed) TransferNotice(message: t.failures.nickname),
      ],
    ),
    actions: [
      TextButton(onPressed: _busy ? null : () => TransferSteps.finish(context), child: Text(t.general.cancel)),
      FilledButton(
        onPressed: _busy ? null : _save,
        child: LoadingContent.action(
          busy: _status == _NicknameStatus.saving,
          semanticsLabel: t.general.save,
          content: Text(_status == _NicknameStatus.failed ? t.progressPage.retry : t.general.confirm),
        ),
      ),
    ],
  );
}

class _ClipboardSetting extends StatelessWidget {
  const _ClipboardSetting({required this.device, required this.offline});
  final Device device;
  final bool offline;

  @override
  Widget build(BuildContext context) {
    final clipboard = context.watch(clipboardPeersProvider);
    final id = device.fingerprint;
    final enabled = clipboard.enabled.contains(id);
    final unsaved = clipboard.unsaved[id];
    final canSync = !offline && device.https && id.trim().isNotEmpty;
    void setEnabled(bool value) => context.ref.notifier(clipboardPeersProvider).setEnabled(id, value);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsSwitch(
          key: const ValueKey('device_details.clipboard'),
          icon: Symbols.content_paste_rounded,
          label: t.deviceDetailsPage.clipboardSync,
          description: canSync ? t.deviceDetailsPage.clipboardSyncHint : t.deviceDetailsPage.clipboardUnavailable,
          value: enabled,
          onChanged: !clipboard.saving && (canSync || enabled) ? setEnabled : null,
        ),
        if (unsaved != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TransferNotice(
              message: unsaved ? t.deviceDetailsPage.clipboardNotSaved : t.deviceDetailsPage.clipboardRevokePending,
              action: TextButton(
                onPressed: clipboard.saving || (unsaved && !canSync) ? null : () => setEnabled(unsaved),
                child: Text(t.progressPage.retry),
              ),
            ),
          ),
      ],
    );
  }
}

const _detailInsets = EdgeInsets.fromLTRB(16, 0, 16, 16);

class _ConnectionDetails extends StatefulWidget {
  const _ConnectionDetails({required this.device, required this.offline});
  final Device device;
  final bool offline;

  @override
  State<_ConnectionDetails> createState() => _ConnectionDetailsState();
}

class _ConnectionDetailsState extends State<_ConnectionDetails> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final device = widget.device;
    final labels = t.deviceDetailsPage.channels;
    if (widget.offline) {
      return SettingsRow(icon: Symbols.cloud_off_rounded, label: labels.title, description: t.general.offline);
    }
    final channels = device.channels.whereType<HttpChannel>().toList();
    final secure = channels.where((c) => c.https).toList();
    final plain = channels.where((c) => !c.https).toList();
    final encrypted = device.https && plain.isEmpty;
    final summary = [
      if (device.ip == null && channels.isEmpty)
        labels.unavailable
      else if (encrypted)
        labels.encrypted
      else if (secure.isNotEmpty && plain.isNotEmpty)
        labels.mixed
      else
        labels.unencrypted,
      if (channels.isNotEmpty && channels.every((c) => c.outbound == ChannelOutbound.failed)) labels.unreachable,
    ];
    return SettingsDisclosure(
      key: const ValueKey('device_details.connection'),
      icon: encrypted ? Symbols.lock_rounded : Symbols.lock_open_rounded,
      title: labels.title,
      summary: summary.join(' · '),
      summaryMaxLines: null,
      expanded: _expanded,
      onChanged: (value) => setState(() => _expanded = value),
      childrenPadding: _detailInsets,
      children: [
        if (device.version.isNotEmpty)
          Text(t.deviceDetailsPage.info.protocol(version: device.version), style: Theme.of(context).textTheme.labelLargeEmphasized),
        if (channels.isEmpty) Text(labels.unavailable),
        for (final group in [secure, plain])
          if (group.isNotEmpty)
            Column(
              key: ValueKey('device_details.http_channels.${group.first.protocolLabel}'),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [for (final channel in group) _ChannelInfo(channel)],
            ),
      ],
    );
  }
}

class _ChannelInfo extends StatelessWidget {
  const _ChannelInfo(this.channel);
  final HttpChannel channel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final host = channel.host.contains(':') && !channel.host.startsWith('[') ? '[${channel.host}]' : channel.host;
    final endpoint = '$host:${channel.port}';
    final labels = t.deviceDetailsPage.channels;
    final large = WorkspaceSurface.isCompact(context) && WorkspaceSurface.hasLargeText(context);
    Widget direction(String label, String status, {bool failed = false}) {
      final title = Text(label, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant));
      final value = Text(status, style: theme.textTheme.bodyMedium?.copyWith(color: failed ? theme.colorScheme.error : null));
      if (large) {
        return OverflowBar(alignment: MainAxisAlignment.spaceBetween, spacing: 12, overflowSpacing: 2, children: [title, value]);
      }
      return Row(
        spacing: 12,
        children: [
          Expanded(child: title),
          Flexible(child: value),
        ],
      );
    }

    return Column(
      spacing: large ? 12 : 4,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InlineCopy(
          value: endpoint,
          tooltip: labels.copy,
          builder: (button) => Row(
            children: [
              Expanded(
                child: SelectableText('${channel.protocolLabel} · $endpoint', textDirection: TextDirection.ltr, style: theme.textTheme.titleSmall),
              ),
              button,
            ],
          ),
        ),
        direction(labels.outgoing, channel.outgoingStatus, failed: channel.outbound == ChannelOutbound.failed),
        direction(labels.incoming, channel.incomingStatus),
      ],
    );
  }
}

class _ConnectionHistory extends StatefulWidget {
  const _ConnectionHistory({required this.fingerprint, super.key});
  final String fingerprint;

  @override
  State<_ConnectionHistory> createState() => _ConnectionHistoryState();
}

class _ConnectionHistoryState extends State<_ConnectionHistory> {
  bool _expanded = false;
  List<DeviceLog>? _logs;
  bool _loading = false;
  bool _failed = false;

  Future<void> _load() async {
    if (_loading) return;
    setState(() => _loading = true);
    List<DeviceLog>? result;
    try {
      result = await context.read(discoveryTransportProvider).deviceLogs(widget.fingerprint);
    } catch (e, st) {
      Logger('DeviceDetails').warning('Could not load device observations', e, st);
    }
    if (!mounted) return;
    setState(() {
      _loading = false;
      _failed = result == null;
      _logs = result ?? _logs;
    });
  }

  @override
  Widget build(BuildContext context) {
    final labels = t.deviceDetailsPage.logs;
    final theme = Theme.of(context);
    final entries = [
      for (final log in _logs ?? const <DeviceLog>[]) (time: SystemDateTimeFormatter.time(context, log.timestamp), description: log.description),
    ];
    final stackTime = WorkspaceSurface.isCompact(context) && WorkspaceSurface.hasLargeText(context);
    final actionLabel = _failed ? t.progressPage.retry : labels.refresh;
    return InlineCopy.withFeedback(
      value: _expanded ? entries.map((entry) => '[${entry.time}] ${entry.description}').join('\n') : '',
      tooltip: labels.copy,
      builder: (copy, feedback) => SettingsDisclosure(
        key: const ValueKey('device_details.logs'),
        icon: Symbols.history_rounded,
        title: labels.title,
        expandedActions: [
          if (entries.isNotEmpty) copy,
          IconButton(
            tooltip: actionLabel,
            style: IconButton.styleFrom(minimumSize: const Size.square(kMinInteractiveDimension), visualDensity: VisualDensity.standard),
            // Keep taps on this button while busy. A disabled child lets the disclosure collapse.
            onPressed: _load,
            icon: LoadingContent.action(busy: _loading, semanticsLabel: actionLabel, content: const Icon(Symbols.refresh_rounded)),
          ),
        ],
        expanded: _expanded,
        onChanged: (value) async {
          setState(() => _expanded = value);
          if (value && _logs == null) await _load();
        },
        childrenPadding: _detailInsets,
        children: [
          ?feedback,
          if (_failed) TransferNotice(message: entries.isEmpty ? t.failures.logs : t.failures.refreshLogs, centered: entries.isEmpty),
          if (_logs != null && entries.isEmpty && !_failed) Text(labels.empty, textAlign: TextAlign.center),
          for (final entry in entries)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Flex(
                direction: stackTime ? Axis.vertical : Axis.horizontal,
                mainAxisSize: MainAxisSize.min,
                spacing: stackTime ? 2 : 12,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(entry.time, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                  if (stackTime)
                    Text(entry.description, style: theme.textTheme.bodyMedium)
                  else
                    Expanded(child: Text(entry.description, style: theme.textTheme.bodyMedium)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

extension on HttpChannel {
  String get protocolLabel => https ? 'HTTPS' : 'HTTP';

  /// This device → the peer.
  String get outgoingStatus {
    return switch (outbound) {
      ChannelOutbound.reachable => t.deviceDetailsPage.channels.works,
      ChannelOutbound.untested => t.deviceDetailsPage.channels.notTested,
      ChannelOutbound.failed => t.deviceDetailsPage.channels.failed,
    };
  }

  /// The peer → this device.
  String get incomingStatus {
    return inbound != null ? t.deviceDetailsPage.channels.works : t.deviceDetailsPage.channels.notSeen;
  }
}

extension on DeviceLog {
  String get description {
    return switch (event) {
      DeviceLogOutbound(:final channel) => t.deviceDetailsPage.logs.outbound(protocol: channel.protocolLabel, host: channel.host),
      DeviceLogOutboundFailed(:final channel, :final error) => t.deviceDetailsPage.logs.outboundFailed(
        protocol: channel.protocolLabel,
        host: channel.host,
        error: TransferIssue.identify(error, fallback: TransferIssue.address).feedback.title,
      ),
      DeviceLogInbound(:final channel) => t.deviceDetailsPage.logs.inbound(protocol: channel.protocolLabel, host: channel.host),
      DeviceLogMulticastInbound(:final host) => t.deviceDetailsPage.logs.multicastInbound(host: host),
    };
  }
}
