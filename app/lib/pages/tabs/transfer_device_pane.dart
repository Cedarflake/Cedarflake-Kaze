import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/tabs/send_tab_vm.dart';
import 'package:localsend_app/pages/troubleshoot_page.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

class TransferDevicePane extends StatelessWidget {
  const TransferDevicePane({
    required this.vm,
    required this.busy,
    required this.deviceTile,
    required this.scanButton,
    required this.onFavorites,
    required this.onAddress,
    this.devices,
    this.onRefresh,
    super.key,
  });

  final SendTabVm vm;
  final bool busy;
  final Widget Function(Device) deviceTile;
  final Widget scanButton;
  final VoidCallback onFavorites;
  final VoidCallback onAddress;
  final Iterable<Device>? devices;
  final RefreshCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    final list = ListView(
      primary: onRefresh == null ? null : false,
      physics: onRefresh == null ? null : const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(8, 12, 8, 16),
      children: [_devices(context)],
    );
    return Column(
      children: [
        Expanded(
          child: onRefresh == null ? list : RefreshIndicator(onRefresh: onRefresh!, child: list),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 0, 20, 12),
          child: _deviceTools(context),
        ),
      ],
    );
  }

  Widget _deviceTools(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: busy ? null : onAddress,
              icon: const Icon(Symbols.add_rounded),
              label: Text(t.sendTab.connectByIp, overflow: TextOverflow.ellipsis),
            ),
          ),
        ),
        IconButton(
          tooltip: t.troubleshootPage.title,
          onPressed: () => context.push(() => const TroubleshootPage()),
          icon: const Icon(Symbols.help_rounded, size: 22),
        ),
      ],
    );
  }

  Widget _devices(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final visible = devices ?? vm.nearbyDevices;
    final favorites = visible.where(vm.favoriteDevices.containsDevice).toList();
    final others = visible.where((device) => !vm.favoriteDevices.containsDevice(device)).toList();
    Widget heading(String label) => Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
      child: Text(label, style: theme.textTheme.labelLarge?.copyWith(color: colors.primary)),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: TransferSectionHeader(
            title: busy || vm.selectedFiles.isEmpty ? t.sendTab.nearbyDevices : t.sendTab.chooseDevice,
            actions: [
              IconButton(
                tooltip: t.dialogs.favoriteDialog.title,
                icon: const Icon(Symbols.star_rounded),
                onPressed: busy ? null : onFavorites,
              ),
              scanButton,
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (favorites.isNotEmpty) ...[
          heading(t.dialogs.favoriteDialog.title),
          ...favorites.map(deviceTile),
          if (others.isNotEmpty) heading(t.sendTab.nearbyDevices),
        ],
        ...others.map(deviceTile),
        if (visible.isEmpty) ...[
          const SizedBox(height: 72),
          if (context.watch(transferStartupProvider) != TransferStartup.ready)
            SizedBox(height: 80, child: LoadingContent(semanticsLabel: t.sendTab.scanning))
          else
            TransferPlaceholder(icon: Symbols.devices_rounded, title: t.sendTab.noDevices, hint: t.sendTab.help),
          const SizedBox(height: 16),
        ],
      ],
    );
  }
}
