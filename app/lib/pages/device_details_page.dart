// Modified by Cedarflake for Kaze: share device names and favorite actions with the desktop list.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/verify_page.dart';
import 'package:localsend_app/provider/clipboard_provider.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/util/system_date_time_formatter.dart';
import 'package:localsend_app/util/ui/clipboard.dart';
import 'package:localsend_app/util/ui/transfer_feedback.dart';
import 'package:localsend_app/widget/big_button.dart';
import 'package:localsend_app/widget/dialogs/favorite_delete_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_edit_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/responsive_list_view.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:logging/logging.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

String deviceLabel(Device device, String? nickname) =>
    nickname == null || nickname == device.alias ? device.alias : t.deviceDetailsPage.nameWithNickname(nickname: nickname, name: device.alias);

Future<void> toggleDeviceFavorite(BuildContext context, Device device) async {
  final ref = context.ref;
  final favoriteEntry = ref.read(favoritesProvider).findDevice(device);
  if (favoriteEntry != null) {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => FavoriteDeleteDialog(favoriteEntry),
    );
    if (result == true && context.mounted) {
      await ref.redux(favoritesProvider).dispatchAsync(RemoveFavoriteAction(deviceFingerprint: device.fingerprint));
    }
  } else {
    await showDialog(
      context: context,
      builder: (_) => FavoriteEditDialog(prefilledDevice: device),
    );
  }
}

/// Shows the general information of a discovered device, what is known about
/// each direction of its channels, and the log of its retained observations.
class DeviceDetailsPage extends StatefulWidget {
  final Device device;

  const DeviceDetailsPage({required this.device});

  @override
  State<DeviceDetailsPage> createState() => _DeviceDetailsPageState();
}

class _DeviceDetailsPageState extends State<DeviceDetailsPage> with Refena {
  List<DeviceLog> _logs = const [];
  bool _logsLoading = true;
  bool _logsFailed = false;

  @override
  void initState() {
    super.initState();
    ensureRef(_loadLogs);
  }

  Future<void> _loadLogs(Ref ref) async {
    if (!mounted) return;
    setState(() {
      _logsLoading = true;
      _logsFailed = false;
    });
    try {
      final logs = await ref.read(discoveryTransportProvider).deviceLogs(widget.device.fingerprint);
      if (mounted) setState(() => _logs = logs);
    } catch (e, st) {
      Logger('DeviceDetails').warning('Could not load device observations', e, st);
      if (mounted) setState(() => _logsFailed = true);
    } finally {
      if (mounted) setState(() => _logsLoading = false);
    }
  }

  Future<void> _editNickname(String? nickname) async {
    var name = nickname ?? '';
    final result = await showDialog<String>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(t.deviceDetailsPage.nickname),
        scrollable: true,
        constraints: transferEditorConstraints,
        insetPadding: transferEditorInsets,
        content: SizedBox(
          width: 400,
          child: TextFormField(
            initialValue: name,
            autofocus: true,
            decoration: InputDecoration(hintText: widget.device.alias, helperText: t.deviceDetailsPage.nicknameHint, helperMaxLines: 4),
            onChanged: (value) => name = value,
            onFieldSubmitted: (value) => Navigator.pop(dialog, value),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog), child: Text(t.general.cancel)),
          FilledButton(onPressed: () => Navigator.pop(dialog, name), child: Text(t.general.confirm)),
        ],
      ),
    );
    if (result != null && mounted) {
      await ref.notifier(deviceNicknamesProvider).rename(widget.device.fingerprint, result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final device = widget.device;
    final nickname = ref.watch(deviceNicknamesProvider.select((names) => names[device.fingerprint]));
    final name = deviceLabel(device, nickname);
    final favoriteEntry = ref.watch(favoritesProvider).findDevice(device);
    final httpChannels = device.channels.whereType<HttpChannel>().toList();
    final clipboard = ref.watch(clipboardPeersProvider);
    final syncEnabled = clipboard.enabled.contains(device.fingerprint);
    final unsaved = clipboard.unsaved[device.fingerprint];
    final canSync = device.https && device.fingerprint.trim().isNotEmpty;
    return Scaffold(
      appBar: AppBar(
        title: Text(t.deviceDetailsPage.title),
      ),
      body: ResponsiveListView(
        padding: transferDetailPadding,
        tabletPadding: transferWideDetailPadding,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 12,
            children: [
              Flexible(
                child: BigButton(
                  icon: Symbols.star_rounded,
                  label: t.deviceDetailsPage.favorite,
                  filled: favoriteEntry != null,
                  width: 120,
                  onTap: () => toggleDeviceFavorite(context, device),
                ),
              ),
              if (device.fingerprint.isNotEmpty)
                Flexible(
                  child: BigButton(
                    icon: Symbols.edit_rounded,
                    label: t.deviceDetailsPage.nickname,
                    filled: false,
                    width: 120,
                    onTap: () => _editNickname(nickname),
                  ),
                ),
              Flexible(
                child: BigButton(
                  icon: Symbols.verified_user_rounded,
                  label: t.deviceDetailsPage.verify,
                  filled: false,
                  width: 120,
                  onTap: () async => await context.push(
                    () => VerifyPage(
                      fingerprint: CombinedFingerprint.load(context, device.fingerprint),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Table(
            columnWidths: const {
              0: IntrinsicColumnWidth(),
              1: FlexColumnWidth(),
            },
            children: [
              for (final entry in {
                t.deviceDetailsPage.info.name: name,
                if (device.version.isNotEmpty) t.deviceDetailsPage.info.version: t.deviceDetailsPage.info.protocol(version: device.version),
              }.entries)
                TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 16, bottom: 8),
                      child: Text(entry.key, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: SelectableText(entry.value),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            key: const ValueKey('device_details.clipboard'),
            shape: transferTileShape,
            contentPadding: EdgeInsets.zero,
            title: Text(t.deviceDetailsPage.clipboardSync),
            subtitle: Text(canSync ? t.deviceDetailsPage.clipboardSyncHint : t.deviceDetailsPage.clipboardUnavailable),
            value: syncEnabled,
            onChanged: !clipboard.saving && (canSync || syncEnabled)
                ? (enabled) => ref.notifier(clipboardPeersProvider).setEnabled(device.fingerprint, enabled)
                : null,
          ),
          if (unsaved != null)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                unsaved ? t.deviceDetailsPage.clipboardNotSaved : t.deviceDetailsPage.clipboardRevokePending,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.error),
              ),
              trailing: TextButton(
                onPressed: clipboard.saving || (unsaved && !canSync)
                    ? null
                    : () => ref.notifier(clipboardPeersProvider).setEnabled(device.fingerprint, unsaved),
                child: Text(t.progressPage.retry),
              ),
            ),
          if (httpChannels.isNotEmpty) ...[
            const SizedBox(height: 24),
            TransferSectionHeader(title: t.deviceDetailsPage.channels.title, actions: const []),
            const SizedBox(height: 8),
            for (final group in [httpChannels.where((c) => c.https).toList(), httpChannels.where((c) => !c.https).toList()])
              if (group.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _HttpChannels(alias: name, channels: group),
                ),
          ],
          const SizedBox(height: 24),
          TransferSectionHeader(
            title: t.deviceDetailsPage.logs.title,
            actions: [
              IconButton(
                tooltip: t.progressPage.retry,
                icon: const Icon(Symbols.refresh_rounded),
                onPressed: _logsLoading ? null : () => _loadLogs(ref),
              ),
              IconButton(
                tooltip: t.general.copy,
                icon: const Icon(Symbols.content_copy_rounded),
                onPressed: _logs.isEmpty
                    ? null
                    : () => context.copyWithFeedback(
                        _logs.map((log) => '[${SystemDateTimeFormatter.time(context, log.timestamp)}] ${log.description}').join('\n'),
                      ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (_logsLoading && _logs.isEmpty)
            const LinearProgressIndicator()
          else if (_logsFailed && _logs.isEmpty)
            Row(
              children: [
                Expanded(
                  child: Text(t.failures.logs, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                ),
                TextButton(onPressed: () => _loadLogs(ref), child: Text(t.progressPage.retry)),
              ],
            )
          else if (_logs.isEmpty)
            Text(t.deviceDetailsPage.logs.empty, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant))
          else
            ..._logs.map(
              (log) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('[${SystemDateTimeFormatter.time(context, log.timestamp)}]'),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(log.description),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Transport groups reflect the security configured for each actual address.
class _HttpChannels extends StatelessWidget {
  final String alias;
  final List<HttpChannel> channels;
  const _HttpChannels({required this.alias, required this.channels});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final outgoing = _outgoingState(channels);
    final incoming = channels.any((c) => c.inbound != null) ? _ArrowState.works : _ArrowState.unknown;
    final rightwards = Directionality.of(context) == TextDirection.ltr;
    return Card.filled(
      shape: transferTileShape,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: ValueKey('device_details.http_channels.${channels.first.protocolLabel}'),
        onTap: () async => await showTransferSheet<void>(context, _HttpChannelsSheet(channels: channels)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(channels.first.https ? Symbols.lock_rounded : Symbols.lan_rounded, size: 20, color: theme.colorScheme.primary),
                  const SizedBox(width: 8),
                  Expanded(child: Text(channels.first.protocolLabel, style: theme.textTheme.titleMedium)),
                  const Icon(Symbols.chevron_right_rounded),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: Text(t.deviceDetailsPage.channels.you, style: theme.textTheme.bodyMedium)),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Icon(Symbols.swap_horiz_rounded, size: 20)),
                  Expanded(
                    child: Text(alias, textAlign: TextAlign.end, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodyMedium),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _DirectionStatusRow(
                label: t.deviceDetailsPage.channels.outgoing,
                state: outgoing,
                rightwards: rightwards,
                status: _outgoingLabel(outgoing),
              ),
              const SizedBox(height: 4),
              _DirectionStatusRow(
                label: t.deviceDetailsPage.channels.incoming,
                state: incoming,
                rightwards: !rightwards,
                status: incoming == _ArrowState.works ? t.deviceDetailsPage.channels.works : t.deviceDetailsPage.channels.notSeen,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HttpChannelsSheet extends StatelessWidget {
  final List<HttpChannel> channels;
  const _HttpChannelsSheet({required this.channels});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(channels.first.protocolLabel, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        Flexible(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                for (final channel in channels) _ChannelInfo(channel),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _ChannelInfo extends StatelessWidget {
  final HttpChannel channel;
  const _ChannelInfo(this.channel);

  @override
  Widget build(BuildContext context) {
    final rightwards = Directionality.of(context) == TextDirection.ltr;
    final host = channel.host.contains(':') && !channel.host.startsWith('[') ? '[${channel.host}]' : channel.host;
    return Card.filled(
      shape: transferTileShape,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SelectableText('${channel.protocolLabel} · $host:${channel.port}'),
            const SizedBox(height: 8),
            _DirectionStatusRow(
              label: t.deviceDetailsPage.channels.outgoing,
              state: _outgoingState([channel]),
              rightwards: rightwards,
              status: channel.outgoingStatus,
            ),
            const SizedBox(height: 4),
            _DirectionStatusRow(
              label: t.deviceDetailsPage.channels.incoming,
              state: channel.inbound != null ? _ArrowState.works : _ArrowState.unknown,
              rightwards: !rightwards,
              status: channel.incomingStatus,
            ),
          ],
        ),
      ),
    );
  }
}

_ArrowState _outgoingState(List<HttpChannel> channels) {
  if (channels.any((c) => c.outbound == ChannelOutbound.reachable)) return _ArrowState.works;
  if (channels.any((c) => c.outbound == ChannelOutbound.failed)) return _ArrowState.failed;
  return _ArrowState.unknown;
}

enum _ArrowState { works, unknown, failed }

String _outgoingLabel(_ArrowState state) => switch (state) {
  _ArrowState.works => t.deviceDetailsPage.channels.works,
  _ArrowState.unknown => t.deviceDetailsPage.channels.notTested,
  _ArrowState.failed => t.deviceDetailsPage.channels.failed,
};

/// An accessible direction label and explicit status, not color alone.
class _DirectionStatusRow extends StatelessWidget {
  final String label;
  final _ArrowState state;
  final bool rightwards;
  final String status;
  const _DirectionStatusRow({required this.label, required this.state, required this.rightwards, required this.status});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = switch (state) {
      _ArrowState.works => theme.colorScheme.primary,
      _ArrowState.unknown => theme.colorScheme.onSurfaceVariant,
      _ArrowState.failed => theme.colorScheme.error,
    };
    return Row(
      children: [
        Icon(rightwards ? Symbols.arrow_forward_rounded : Symbols.arrow_back_rounded, color: color, size: 20),
        const SizedBox(width: 8),
        Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
        Flexible(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                switch (state) {
                  _ArrowState.works => Symbols.check_circle_rounded,
                  _ArrowState.unknown => Symbols.info_rounded,
                  _ArrowState.failed => Symbols.error_rounded,
                },
                color: color,
                size: 18,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  status,
                  style: theme.textTheme.bodySmall?.copyWith(color: color),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
        ),
      ],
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
