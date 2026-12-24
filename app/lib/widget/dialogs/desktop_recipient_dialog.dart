import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/pages/home_page_controller.dart';
import 'package:localsend_app/pages/tabs/send_tab_vm.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/selection/desktop_recipient_provider.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/address_input_dialog.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/recipient_strip.dart';
import 'package:localsend_app/widget/transfer_activity.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

class DesktopRecipientDialog extends StatefulWidget {
  const DesktopRecipientDialog({required this.files, required this.scanButton, super.key});

  final List<CrossFile> files;
  final Widget scanButton;

  @override
  State<DesktopRecipientDialog> createState() => _DesktopRecipientDialogState();
}

class _DesktopRecipientDialogState extends State<DesktopRecipientDialog> {
  var _selection = const DesktopRecipients({});

  void _select(Device device, bool checked) {
    setState(() => _selection = _selection.withDevice(device, selected: checked));
  }

  void _close([List<Device>? targets]) {
    if (mounted && ModalRoute.isCurrentOf(context) == true) Navigator.pop(context, targets);
  }

  Future<void> _connect() async {
    final device = await showDialog<Device>(
      context: context,
      animationStyle: KazeMotion.modal(context),
      builder: (_) => const AddressInputDialog(preferIp: true),
    );
    if (!mounted || device == null) return;
    await context.redux(nearbyDevicesProvider).dispatchAsync(RegisterDeviceAction(device));
    if (mounted) _select(device, true);
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(sendTabVmProvider);
    final current = ModalRoute.isCurrentOf(context) == true;
    final interrupted =
        !identical(vm.selectedFiles, widget.files) ||
        context.watch(sendProvider.select((s) => s.isNotEmpty)) ||
        workspaceReceiveSession(context) != null;
    // A new Explorer selection or an incoming transfer can replace the batch under this route.
    if (interrupted && current) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _close());
    }

    final devices = [
      ...vm.nearbyDevices.where(vm.favoriteDevices.containsDevice),
      ...vm.nearbyDevices.where((d) => !vm.favoriteDevices.containsDevice(d)),
    ];
    final targets = _selection.resolve(devices);
    final scanning =
        context.watch(transferStartupProvider) != TransferStartup.ready ||
        context.watch(nearbyDevicesProvider.select((s) => s.runningFavoriteScan || s.runningIps.isNotEmpty));
    return AlertDialog(
      title: Row(
        children: [
          Expanded(child: Text(t.sendTab.chooseDevice)),
          if (devices.isNotEmpty) IconButton(tooltip: t.sendTab.connectByIp, onPressed: _connect, icon: const Icon(Symbols.add_rounded)),
          widget.scanButton,
        ],
      ),
      content: SizedBox(
        width: 384,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (devices.isNotEmpty)
                RecipientStrip(
                  desktop: true,
                  devices: devices,
                  displayName: vm.displayName,
                  isSelected: _selection.contains,
                  onToggle: (device) => _select(device, !_selection.contains(device)),
                )
              else if (scanning)
                SizedBox(
                  height: RecipientStrip.height(context),
                  child: LoadingContent(semanticsLabel: t.sendTab.scanning),
                )
              else
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Text(t.sendTab.discoveryHint, textAlign: TextAlign.center),
                ),
              if (devices.isEmpty)
                Center(
                  child: TextButton.icon(
                    onPressed: _connect,
                    icon: const Icon(Symbols.add_rounded),
                    label: Text(t.sendTab.connectByIp),
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: _close, child: Text(t.general.cancel)),
        FilledButton(
          onPressed: interrupted || targets.isEmpty ? null : () => _close(targets),
          child: Text(targets.isEmpty ? t.sendTab.title : sendLabel(vm, targets), maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}
