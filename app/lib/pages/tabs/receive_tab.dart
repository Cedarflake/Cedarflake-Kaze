// Modified by Cedarflake for Kaze: keep local device details next to the transfer status.
import 'package:flutter/services.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/changelog_page.dart';
import 'package:localsend_app/pages/receive_history_page.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/next_receive_folder_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/whats_new_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/whats_new_dialog.dart';
import 'package:localsend_app/widget/responsive_list_view.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/addons.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

class ReceiverStatusButton extends StatelessWidget {
  const ReceiverStatusButton({required this.onSettings, this.inAppBar = false, this.compactBanner = false});

  final VoidCallback onSettings;
  final bool inAppBar;
  final bool compactBanner;

  @override
  Widget build(BuildContext context) {
    final online = context.watch(serverProvider.select((state) => state != null));
    final starting = !online && context.watch(transferStartupProvider) == TransferStartup.starting;
    final status = starting
        ? ''
        : online
        ? t.sendTab.ready
        : t.general.offline;
    final colors = Theme.of(context).colorScheme;
    final hasNextFolder = context.watch(nextReceiveFolderProvider) != null;
    final onlineIcon = hasNextFolder ? Symbols.folder_open_rounded : Symbols.wifi_rounded;
    final icon = Icon(online ? onlineIcon : Symbols.wifi_off_rounded, size: 20, color: online ? colors.primary : colors.error);
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 360 || MediaQuery.textScalerOf(context).scale(16) > 20;

    Widget button(VoidCallback onPressed, bool expanded) => compact
        ? IconButton(tooltip: status, icon: icon, onPressed: onPressed)
        : TextButton.icon(
            onPressed: onPressed,
            icon: icon,
            style: TextButton.styleFrom(foregroundColor: colors.onSurface),
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: width * .36),
                  child: Text(status, maxLines: 1, overflow: TextOverflow.ellipsis),
                ),
                const SizedBox(width: 4),
                DisclosureArrow(expanded: expanded, size: 18),
              ],
            ),
          );

    if (Theme.of(context).platform.isKazeMobile || width < 600) {
      Future<void> showDetails() async {
        final settings = await showTransferSheet<bool>(
          context,
          SingleChildScrollView(child: _DeviceInfo(onSettings: () => Navigator.pop(context, true))),
        );
        if (settings == true && context.mounted && ModalRoute.isCurrentOf(context) == true) onSettings();
      }

      if (!inAppBar) {
        final name = context.watch(settingsProvider.select((s) => s.alias));
        final alias = context.watch(serverProvider.select((server) => server?.alias)) ?? name;
        return Semantics(
          button: true,
          label: t.sendTab.thisDevice,
          child: TransferBanner(
            compact: compactBanner,
            tonal: true,
            offline: !online && !starting,
            title: status,
            subtitle: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 6,
              children: [
                Flexible(
                  child: Text(
                    alias,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSecondaryContainer),
                  ),
                ),
                Icon(Symbols.info_rounded, size: 18, color: colors.onSecondaryContainer),
              ],
            ),
            onTap: showDetails,
          ),
        );
      }
      return button(showDetails, false);
    }

    const panelWidth = 352.0;
    return MenuAnchor(
      animated: !KazeMotion.reduced(context),
      semanticLabel: status,
      alignmentOffset: const Offset(-panelWidth, 12),
      reservedPadding: const EdgeInsets.all(16),
      style: MenuStyle(
        alignment: AlignmentDirectional.bottomEnd,
        padding: const WidgetStatePropertyAll(EdgeInsets.zero),
        shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
        backgroundColor: WidgetStatePropertyAll(colors.surfaceContainerHigh),
        elevation: const WidgetStatePropertyAll(2),
        shadowColor: WidgetStatePropertyAll(colors.shadow.withValues(alpha: .20)),
      ),
      builder: (context, controller, _) => button(controller.isOpen ? controller.close : () => controller.open(), controller.isOpen),
      menuChildren: [
        Builder(
          builder: (context) => SizedBox(
            width: panelWidth,
            child: _DeviceInfo(
              onSettings: () {
                MenuController.maybeOf(context)?.close();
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
  const _DeviceInfo({this.onSettings});

  final VoidCallback? onSettings;

  @override
  Widget build(BuildContext context) {
    final server = context.watch(serverProvider);
    final name = context.watch(settingsProvider.select((settings) => settings.alias));
    final alias = server?.alias ?? name;
    final nextFolder = context.watch(nextReceiveFolderProvider);
    final ips = context.watch(localIpProvider.select((state) => state.localIps));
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
              CircleAvatar(
                backgroundColor: colors.primaryContainer,
                foregroundColor: colors.onPrimaryContainer,
                child: const Icon(Symbols.devices_rounded, size: 22),
              ),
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
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16, 6, theme.platform.isKazeMobile ? 0 : 6, 6),
              child: Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                columnWidths: const {0: IntrinsicColumnWidth(), 1: FlexColumnWidth()},
                children: [
                  for (final (index, ip) in ips.indexed)
                    TableRow(
                      children: [
                        if (index == 0) Text('IP', style: caption) else const SizedBox.shrink(),
                        Row(
                          children: [
                            Expanded(child: SelectableText(ip, style: theme.textTheme.bodyMedium)),
                            IconButton(
                              tooltip: t.general.copy,
                              icon: const Icon(Symbols.content_copy_rounded, size: 18),
                              onPressed: () async {
                                await Clipboard.setData(ClipboardData(text: ip));
                                if (context.mounted) context.showSnackBar(t.general.copiedToClipboard);
                              },
                            ),
                          ],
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
          if (context.watch(whatsNewBannerProvider) != null) const Padding(padding: EdgeInsets.only(top: 16), child: _WhatsNewBanner()),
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

/// Announces the release the app was just updated to, see [whatsNewBannerProvider].
class _WhatsNewBanner extends StatelessWidget {
  const _WhatsNewBanner();

  @override
  Widget build(BuildContext context) {
    final release = context.watch(whatsNewBannerProvider);
    if (release == null) {
      return const SizedBox();
    }

    void dismiss() => context.ref.notifier(whatsNewBannerProvider).setState((_) => null);

    final colors = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(right: 8),
      clipBehavior: Clip.antiAlias,
      shape: const StadiumBorder(),
      color: colors.secondaryContainerIfDark,
      child: InkWell(
        onTap: () async {
          final ref = context.ref;
          final showChangelog = await WhatsNewDialog.open(context, release);
          // Dismissing removes this widget, so the context is no longer usable afterwards.
          ref.notifier(whatsNewBannerProvider).setState((_) => null);
          if (showChangelog) {
            await ref.global.dispatchAsync(NavigateAction.push(const ChangelogPage()));
          }
        },
        child: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Symbols.auto_awesome_rounded, size: 18, color: colors.primary),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  t.whatsNewPage.title(version: release.version),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                onPressed: dismiss,
                tooltip: t.general.close,
                iconSize: 18,
                visualDensity: VisualDensity.compact,
                icon: const Icon(Symbols.close_rounded),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
