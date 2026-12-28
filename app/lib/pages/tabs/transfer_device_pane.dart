import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/tabs/send_tab_vm.dart';
import 'package:localsend_app/pages/troubleshoot_page.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/widget/favorite_devices.dart';
import 'package:localsend_app/widget/nearby_devices_empty.dart';
import 'package:localsend_app/widget/reconnect_feedback.dart';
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
    required this.wasSelected,
    required this.onAddress,
    this.onRefresh,
    super.key,
  });

  final SendTabVm vm;
  final bool busy;
  final Widget Function(Device) deviceTile;
  final Widget scanButton;
  final bool Function(String fingerprint) wasSelected;
  final VoidCallback onAddress;
  final RefreshCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    final groups = FavoriteGroups(vm.favoriteDevices, vm.nearbyDevices);
    final favorites = groups.favorites;
    final others = groups.others;
    final list = CustomScrollView(
      primary: false,
      physics: onRefresh == null ? null : const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
          sliver: SliverMainAxisGroup(
            slivers: [
              if (favorites.isNotEmpty) ...[
                SliverToBoxAdapter(child: DeviceGroupLabel(t.favoriteDevices.section)),
                SliverList.builder(
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {
                    final row = favorites[index];
                    return FavoritePresence(
                      online: row.live != null,
                      key: ValueKey('saved-${row.saved.id}'),
                      child: row.live != null
                          ? deviceTile(row.live!)
                          : SavedDeviceRow(
                              favorite: row.saved,
                              enabled: !busy,
                              remembered: wasSelected(row.saved.fingerprint),
                            ),
                    );
                  },
                ),
                if (others.isNotEmpty) SliverToBoxAdapter(child: DeviceGroupLabel(t.favoriteDevices.other)),
              ],
              if (others.isNotEmpty)
                SliverList.builder(
                  itemCount: others.length,
                  itemBuilder: (context, index) => KeyedSubtree(
                    key: ValueKey(others[index].fingerprint),
                    child: deviceTile(others[index]),
                  ),
                ),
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
            actions: [scanButton],
          ),
        ),
        Expanded(
          child: ReconnectFeedback(
            enabled: !busy,
            aboveActions: vm.selectedFiles.isNotEmpty,
            child: onRefresh == null ? list : RefreshIndicator(onRefresh: onRefresh!, child: list),
          ),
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
