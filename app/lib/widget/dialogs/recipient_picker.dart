import 'package:localsend_app/feature/selection/domain/recipient_selection.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/pages/tabs/send_tab_vm.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/dialogs/address_input_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/nearby_devices_empty.dart';
import 'package:localsend_app/widget/recipient_strip.dart';
import 'package:localsend_app/widget/transfer_actions.dart';
import 'package:localsend_app/widget/transfer_activity.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

Future<List<Device>?> chooseRecipients(
  BuildContext context, {
  required List<CrossFile> files,
  required Widget scanButton,
}) async {
  final picker = RecipientPicker(files: files, scanButton: scanButton);
  final picked = await openTransferPanel<List<Device>>(context, picker);
  if (!context.mounted || picked == null || picked.isEmpty) return null;
  final vm = context.read(sendTabVmProvider);
  if (!identical(vm.selectedFiles, files) ||
      context.read(homePageControllerProvider).sharedFiles != null ||
      context.read(sendProvider).isNotEmpty ||
      workspaceReceiveSession(context, listen: false) != null) {
    return null;
  }
  final resolved = RecipientSelection.fromDevices(picked).resolve(vm.nearbyDevices);
  return resolved.length == picked.length ? resolved : null;
}

class RecipientPicker extends StatefulWidget {
  const RecipientPicker({required this.files, required this.scanButton, super.key});

  final List<CrossFile> files;
  final Widget scanButton;

  @override
  State<RecipientPicker> createState() => _RecipientPickerState();
}

class _RecipientPickerState extends State<RecipientPicker> {
  var _selection = const RecipientSelection({});

  void _select(Device device, bool checked) {
    setState(() => _selection = _selection.withDevice(device, selected: checked));
  }

  void _close([List<Device>? targets]) {
    if (mounted) TransferSteps.finish(context, targets);
  }

  Future<void> _connect() async {
    final device = await TransferSteps.open<Device>(context, const AddressInputDialog(preferIp: true));
    if (!mounted || device == null) return;
    context.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(device));
    if (mounted) _select(device, true);
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(sendTabVmProvider);
    final share = context.watch(homePageControllerProvider.select((home) => home.sharedFiles));
    final desktop = Theme.of(context).platform.isKazeDesktop;
    final current = ModalRoute.isCurrentOf(context) == true;
    final interrupted =
        share != null ||
        !identical(vm.selectedFiles, widget.files) ||
        context.watch(sendProvider.select((s) => s.isNotEmpty)) ||
        workspaceReceiveSession(context) != null;
    // A replacement draft or share must never inherit an open confirmation.
    if (interrupted && current) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || ModalRoute.isCurrentOf(context) != true) return;
        TransferSteps.discardSteps(context);
        _close();
      });
    }

    final devices = [
      ...vm.nearbyDevices.where(vm.favoriteDevices.containsDevice),
      ...vm.nearbyDevices.where((d) => !vm.favoriteDevices.containsDevice(d)),
    ];
    final targets = _selection.resolve(devices);
    final actions = [
      widget.scanButton,
      if (devices.isNotEmpty) IconButton(tooltip: t.sendTab.connectByIp, onPressed: _connect, icon: const Icon(Symbols.lan_rounded)),
    ];
    final content = devices.isEmpty
        ? NearbyDevicesEmpty(onConnect: _connect)
        : RecipientStrip(
            desktop: desktop,
            devices: devices,
            displayName: vm.displayName,
            isSelected: _selection.contains,
            onToggle: (device) => _select(device, !_selection.contains(device)),
          );
    final cancel = TextButton(onPressed: _close, child: Text(t.general.cancel));
    final confirm = FilledButton(
      onPressed: interrupted || targets.isEmpty ? null : () => _close(targets),
      style: desktop ? null : FilledButton.styleFrom(minimumSize: const Size(96, 48)),
      child: TransferActionLabel(label: targets.isEmpty ? t.sendTab.title : sendLabel(vm, targets)),
    );
    if (desktop) {
      return AlertDialog(
        constraints: TransferForm.deviceConstraints(context),
        title: Row(
          children: [
            Expanded(child: Text(t.sendTab.chooseDevice)),
            ...actions,
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(child: content),
        ),
        actions: [cancel, confirm],
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TransferSectionHeader(title: t.sendTab.chooseDevice, actions: actions),
                  content,
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              cancel,
              const SizedBox(width: 12),
              Flexible(
                child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 280), child: confirm),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
