import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/tabs/send_tab_vm.dart';
import 'package:localsend_app/pages/troubleshoot_page.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/widget/nearby_devices_empty.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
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
    final theme = Theme.of(context);
    final favorites = <Device>[];
    final others = <Device>[];
    for (final device in devices ?? vm.nearbyDevices) {
      (vm.favoriteDevices.containsDevice(device) ? favorites : others).add(device);
    }
    Widget rows(List<Device> group) => SliverList.builder(
      itemCount: group.length,
      itemBuilder: (context, index) => KeyedSubtree(
        key: ValueKey(group[index].fingerprint),
        child: deviceTile(group[index]),
      ),
    );
    final list = CustomScrollView(
      primary: false,
      physics: onRefresh == null ? null : const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
          sliver: SliverMainAxisGroup(
            slivers: [
              if (favorites.isNotEmpty) ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
                    child: Text(t.dialogs.favoriteDialog.title, style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary)),
                  ),
                ),
                rows(favorites),
                if (others.isNotEmpty)
                  const SliverToBoxAdapter(
                    child: Padding(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8), child: Divider(height: 1)),
                  ),
              ],
              if (others.isNotEmpty) rows(others),
              if (favorites.isEmpty && others.isEmpty)
                const SliverToBoxAdapter(
                  child: Padding(padding: EdgeInsets.fromLTRB(12, 48, 12, 16), child: NearbyDevicesEmpty(showIcon: true)),
                ),
            ],
          ),
        ),
      ],
    );
    return Column(
      children: [
        Padding(
          padding: transferPaneHeaderPadding,
          child: TransferSectionHeader(
            title: t.sendTab.nearbyDevices,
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
              label: Text(t.sendTab.connectByIp),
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
}
