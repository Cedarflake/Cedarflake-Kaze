// Modified by Cedarflake for Kaze: keep local device details next to the transfer status.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/changelog.dart';
import 'package:localsend_app/pages/changelog_page.dart';
import 'package:localsend_app/pages/receive_history_page.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/next_receive_folder_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/whats_new_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/device_type_ext.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/dialogs/whats_new_dialog.dart';
import 'package:localsend_app/widget/inline_copy.dart';
import 'package:localsend_app/widget/responsive_list_view.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/transfer_menu_button.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

enum _DeviceDestination { settings, changelog }

class ReceiverStatusButton extends StatelessWidget {
  const ReceiverStatusButton({required this.onSettings, this.inAppBar = false, this.compactBanner = false});

  final VoidCallback onSettings;
  final bool inAppBar;
  final bool compactBanner;

  @override
  Widget build(BuildContext context) {
    final receiverName = context.watch(serverProvider.select((state) => state?.alias));
    final online = receiverName != null;
    final starting = !online && context.watch(transferStartupProvider) == TransferStartup.starting;
    final status = starting
        ? t.sendTab.startingReceiver
        : online
        ? t.sendTab.ready
        : t.general.offline;
    final name = context.watch(settingsProvider.select((s) => s.alias));
    final alias = receiverName ?? name;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final hasNextFolder = context.watch(nextReceiveFolderProvider) != null;
    final offline = !online && !starting;
    final width = MediaQuery.sizeOf(context).width;
    final device = context.watch(deviceInfoProvider.select((info) => info.deviceType));
    final glyph = offline
        ? Symbols.wifi_off_rounded
        : hasNextFolder
        ? Symbols.folder_open_rounded
        : device.icon;

    Widget button(VoidCallback onPressed, bool expanded, {FocusNode? focus}) {
      return Semantics(
        label: t.sendTab.thisDevice,
        expanded: expanded,
        child: TextButton(
          focusNode: focus,
          onPressed: onPressed,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            minimumSize: const Size(48, 48),
            foregroundColor: colors.onSurface,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 12,
            children: [
              TransferEmblem(icon: glyph, offline: offline, size: 36),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: (width * .36).clamp(148.0, 280.0)),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(alias, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.labelLargeEmphasized),
                    Text(
                      status,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(color: offline ? colors.error : colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              DisclosureArrow(expanded: expanded, size: 20),
            ],
          ),
        ),
      );
    }

    if (Theme.of(context).platform.isKazeMobile || width < 600) {
      Future<void> showDetails() async {
        final destination = await showTransferSheet<_DeviceDestination>(
          context,
          Builder(
            builder: (sheet) => SingleChildScrollView(
              child: _DeviceInfo(
                onSettings: () => TransferSteps.finish(sheet, _DeviceDestination.settings),
                onRelease: (release) => _showRelease(sheet, release, openChangelog: () => TransferSteps.finish(sheet, _DeviceDestination.changelog)),
              ),
            ),
          ),
        );
        if (!context.mounted || ModalRoute.isCurrentOf(context) != true) return;
        if (destination == _DeviceDestination.settings) onSettings();
        if (destination == _DeviceDestination.changelog) await context.push(() => const ChangelogPage());
      }

      if (!inAppBar) {
        return Semantics(
          button: true,
          label: t.sendTab.thisDevice,
          child: TransferBanner(
            compact: compactBanner,
            icon: glyph,
            offline: offline,
            title: alias,
            subtitle: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 6,
              children: [
                Flexible(
                  child: Text(
                    status,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onPrimaryContainer),
                  ),
                ),
                Icon(Symbols.info_rounded, size: 18, color: colors.onPrimaryContainer),
              ],
            ),
            onTap: showDetails,
          ),
        );
      }
      return button(showDetails, false);
    }

    const panelWidth = 352.0;
    return TransferMenuButton(
      label: t.sendTab.thisDevice,
      alignmentOffset: const Offset(-panelWidth, 12),
      style: MenuStyle(
        alignment: AlignmentDirectional.bottomEnd,
        padding: const WidgetStatePropertyAll(EdgeInsets.zero),
        shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
        backgroundColor: WidgetStatePropertyAll(colors.surfaceContainerHigh),
        elevation: const WidgetStatePropertyAll(2),
        shadowColor: WidgetStatePropertyAll(colors.shadow.withValues(alpha: .20)),
      ),
      button: (focus, toggle, expanded) => button(toggle, expanded, focus: focus),
      menuChildren: [
        Builder(
          builder: (menu) => SizedBox(
            width: panelWidth,
            child: _DeviceInfo(
              onRelease: (release) {
                MenuController.maybeOf(menu)?.close();
                return _showRelease(context, release);
              },
              onSettings: () {
                MenuController.maybeOf(menu)?.close();
                onSettings();
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _DeviceInfo extends StatelessWidget {
  const _DeviceInfo({this.onSettings, this.onRelease});

  final VoidCallback? onSettings;
  final Future<void> Function(ChangelogRelease)? onRelease;

  @override
  Widget build(BuildContext context) {
    final server = context.watch(serverProvider);
    final name = context.watch(settingsProvider.select((settings) => settings.alias));
    final alias = server?.alias ?? name;
    final nextFolder = context.watch(nextReceiveFolderProvider);
    final ips = context.watch(localIpProvider.select((state) => state.localIps));
    final device = context.watch(deviceInfoProvider.select((info) => info.deviceType));
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final caption = theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              TransferEmblem(icon: device.icon),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.sendTab.thisDevice, style: caption),
                    const SizedBox(height: 2),
                    SelectableText(alias, style: theme.textTheme.titleMedium),
                  ],
                ),
              ),
              if (onSettings != null) IconButton(tooltip: t.general.settings, icon: const Icon(Symbols.settings_rounded), onPressed: onSettings),
            ],
          ),
          if (nextFolder case (path: final path?, revision: _)) ...[
            const SizedBox(height: 16),
            Text(t.sendTab.nextBatch, style: caption),
            const SizedBox(height: 4),
            SelectableText(destinationLabel(path), style: theme.textTheme.bodyMedium),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                onPressed: () => context.notifier(nextReceiveFolderProvider).undo(nextFolder),
                icon: const Icon(Symbols.undo_rounded),
                label: Text(t.sendTab.restoreFolder),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Material(
            color: theme.brightness == Brightness.dark ? colors.surfaceContainerLow : colors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16, 6, theme.platform.isKazeMobile ? 0 : 6, 6),
              child: Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                columnWidths: const {0: IntrinsicColumnWidth(), 1: FlexColumnWidth()},
                children: [
                  for (final (index, ip) in ips.indexed)
                    TableRow(
                      children: [
                        if (index == 0)
                          TableCell(
                            verticalAlignment: TableCellVerticalAlignment.top,
                            child: SizedBox(
                              height: kMinInteractiveDimension,
                              child: Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: Text('IP', style: caption),
                              ),
                            ),
                          )
                        else
                          const SizedBox.shrink(),
                        InlineCopy(
                          value: ip,
                          builder: (copy) => Row(
                            children: [
                              Expanded(
                                child: SelectableText(ip, textDirection: TextDirection.ltr, style: theme.textTheme.bodyMedium),
                              ),
                              copy,
                            ],
                          ),
                        ),
                      ],
                    ),
                  if (ips.isEmpty)
                    TableRow(
                      children: [
                        Text('IP', style: caption),
                        Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: Text(t.general.unknown)),
                      ],
                    ),
                  TableRow(
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: 20),
                        child: Text(t.settingsTab.network.port, style: caption),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: SelectableText(server?.port.toString() ?? t.general.offline, style: theme.textTheme.bodyMedium),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (context.watch(whatsNewBannerProvider) case final release?)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: _WhatsNewBanner(release: release, onOpen: () => onRelease?.call(release) ?? _showRelease(context, release)),
            ),
        ],
      ),
    );
  }
}

class ReceiveTab extends StatelessWidget {
  const ReceiveTab();

  @override
  Widget build(BuildContext context) {
    return ResponsiveListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(t.receiveTab.title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        const Card.filled(child: _DeviceInfo()),
        ListTile(
          leading: const Icon(Symbols.history_rounded),
          title: Text(t.receiveHistoryPage.title),
          trailing: const Icon(Symbols.chevron_right_rounded),
          onTap: () => context.push(() => const ReceiveHistoryPage()),
        ),
      ],
    );
  }
}

void _dismissRelease(Ref ref, ChangelogRelease release) {
  if (ref.container.disposed) return;
  ref.notifier(whatsNewBannerProvider).setState((current) => identical(current, release) ? null : current);
}

Future<void> _showRelease(BuildContext context, ChangelogRelease release, {VoidCallback? openChangelog}) async {
  final ref = context.ref;
  if (!TransferSteps.isCurrent(context) || !identical(ref.read(whatsNewBannerProvider), release)) return;
  final showAll = await WhatsNewDialog.open(context, release);
  _dismissRelease(ref, release);
  if (!showAll || !context.mounted || !TransferSteps.isCurrent(context)) return;
  if (openChangelog != null) {
    openChangelog();
  } else {
    await context.push(() => const ChangelogPage());
  }
}

class _WhatsNewBanner extends StatelessWidget {
  const _WhatsNewBanner({required this.release, required this.onOpen});

  final ChangelogRelease release;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Material(
      color: colors.secondaryContainer,
      shape: transferTileShape,
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: onOpen,
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 4, 14),
                child: Row(
                  spacing: 12,
                  children: [
                    Icon(Symbols.auto_awesome_rounded, size: 20, color: colors.onSecondaryContainer),
                    Expanded(
                      child: Text(
                        t.whatsNewPage.title(version: release.version),
                        style: theme.textTheme.labelLargeEmphasized?.copyWith(color: colors.onSecondaryContainer),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            tooltip: t.general.close,
            onPressed: () => _dismissRelease(context.ref, release),
            color: colors.onSecondaryContainer,
            icon: const Icon(Symbols.close_rounded, size: 20),
          ),
        ],
      ),
    );
  }
}
