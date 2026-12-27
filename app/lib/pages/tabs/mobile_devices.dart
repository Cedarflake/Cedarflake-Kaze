part of 'mobile_transfer.dart';

Future<void> _scan(BuildContext context) async {
  await context.redux(nearbyDevicesProvider).dispatchAsync(RefreshDevicesAction(StartSmartScan()));
}

class _Recipients extends ValueNotifier<List<Device>> {
  _Recipients() : super(const []);
  bool _automatic = true;

  @override
  set value(List<Device> next) {
    // A deliberate selection or deselection must not be overridden by discovery.
    _automatic = false;
    super.value = next;
  }

  void reset() {
    _automatic = true;
    super.value = const [];
  }

  // A send tap only confirms the recipients visible before the refresh.
  bool syncLive(RecipientSelection memory, Iterable<Device> live) {
    final selected = RecipientSelection.fromDevices(value);
    final requested = _automatic
        ? (memory.fingerprints.length == 1 ? RecipientSelection(memory.fingerprints) : const RecipientSelection({}))
        : selected;
    final next = requested.resolve(live);
    final unchanged = next.length == value.length && next.every(selected.contains);
    if (!unchanged || next.indexed.any((entry) => !identical(entry.$2, value[entry.$1]))) {
      super.value = next;
    }
    return unchanged;
  }

  bool _same(Device a, Device b) => RecipientSelection.fromDevices([a]).contains(b);

  bool contains(Device device) => value.any((other) => _same(other, device));

  void toggle(Device device) {
    value = contains(device) ? value.where((d) => !_same(d, device)).toList() : [...value, device];
  }

  void select(Device device) {
    value = [
      for (final current in value) _same(current, device) ? device : current,
      if (!contains(device)) device,
    ];
  }

  List<Device> available(SendTabVm vm) {
    final nearby = vm.nearbyDevices;
    return {
      for (final device in nearby.where(vm.favoriteDevices.containsDevice)) device.fingerprint: device,
      for (final device in nearby) device.fingerprint: device,
    }.values.toList();
  }
}

enum _DeviceAction { favorite, address, refresh, help }

Future<Device?> _newDevice(BuildContext context) {
  const actions = _DeviceActions();
  return openTransferPanel<Device>(context, actions);
}

class _DeviceActions extends StatelessWidget {
  const _DeviceActions();

  Future<void> _choose(BuildContext context, _DeviceAction action) async {
    if (action == _DeviceAction.refresh) {
      final scan = _scan(context);
      TransferSteps.finish(context);
      await scan;
      return;
    }
    if (action == _DeviceAction.help) {
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const TroubleshootPage()));
      return;
    }
    final device = await _deviceAction(context, action);
    if (context.mounted && device != null) TransferSteps.finish(context, device);
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (action, icon, text) in [
          (_DeviceAction.favorite, Symbols.star_rounded, t.dialogs.favoriteDialog.title),
          (_DeviceAction.address, Symbols.lan_rounded, t.sendTab.connectByIp),
          (_DeviceAction.refresh, Symbols.refresh_rounded, t.sendTab.scan),
          (_DeviceAction.help, Symbols.help_rounded, t.troubleshootPage.title),
        ])
          ListTile(shape: transferTileShape, leading: Icon(icon), title: Text(text), onTap: () => _choose(context, action)),
      ],
    ),
  );
}

Future<Device?> _deviceAction(BuildContext context, _DeviceAction choice) =>
    openTransferPanel<Device>(context, choice == _DeviceAction.favorite ? const FavoritesDialog() : const AddressInputDialog(preferIp: true));

void _deviceDetails(BuildContext context, Device device) {
  unawaited(Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => DeviceDetailsPage(device: device))));
}

class _TabletDevices extends StatelessWidget {
  const _TabletDevices({required this.vm, required this.targets, required this.busy, required this.scanButton, required this.onConnect});

  final SendTabVm vm;
  final _Recipients targets;
  final bool busy;
  final Widget scanButton;
  final ValueChanged<_DeviceAction> onConnect;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: targets,
    builder: (context, _, _) => TransferDevicePane(
      vm: vm,
      devices: targets.available(vm),
      busy: busy,
      scanButton: scanButton,
      onRefresh: () => _scan(context),
      onFavorites: () => onConnect(_DeviceAction.favorite),
      onAddress: () => onConnect(_DeviceAction.address),
      deviceTile: (device) => DeviceListTile(
        device: device,
        nameOverride: deviceLabel(device, vm.nicknames[device.fingerprint]),
        flat: true,
        selectOnTap: true,
        isFavorite: vm.favoriteDevices.containsDevice(device),
        onFavoriteTap: () => toggleDeviceFavorite(context, device),
        checked: targets.contains(device),
        onTap: busy ? null : () => targets.toggle(device),
        onDetailsTap: () => _deviceDetails(context, device),
      ),
    ),
  );
}

class _ChooseRecipients extends StatefulWidget {
  const _ChooseRecipients({required this.initial});
  final List<Device> initial;

  @override
  State<_ChooseRecipients> createState() => _ChooseRecipientsState();
}

class _ChooseRecipientsState extends State<_ChooseRecipients> {
  late final _pending = _Recipients()..value = widget.initial;

  @override
  void dispose() {
    _pending.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(sendTabVmProvider);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Flexible(
            child: SingleChildScrollView(
              primary: false,
              child: _DeviceChoices(vm: vm, targets: _pending),
            ),
          ),
          FilledButton(
            onPressed: () => TransferSteps.finish(context, RecipientSelection.fromDevices(_pending.value)),
            child: Text(t.general.done),
          ),
        ],
      ),
    );
  }
}

class _DeviceChoices extends StatelessWidget {
  const _DeviceChoices({required this.vm, required this.targets, this.onPick, this.scanButton, this.enabled = true});
  final bool enabled;
  final SendTabVm vm;
  final _Recipients targets;
  final VoidCallback? onPick;
  final Widget? scanButton;

  @override
  Widget build(BuildContext context) {
    final labels = t.sendTab.mobile;
    final composing = onPick != null;
    void select(Device device) {
      if (composing) {
        targets.value = [device];
        onPick!();
      } else {
        targets.select(device);
      }
    }

    return ValueListenableBuilder(
      valueListenable: targets,
      builder: (context, selected, _) {
        final devices = targets.available(vm);
        Future<void> connect({_DeviceAction? action}) async {
          final result = action == null ? await _newDevice(context) : await _deviceAction(context, action);
          if (!context.mounted || result == null) return;
          await context.redux(nearbyDevicesProvider).dispatchAsync(RegisterDeviceAction(result));
          if (context.mounted) select(result);
        }

        final add = IconButton(
          tooltip: labels.newDevice,
          onPressed: enabled ? connect : null,
          icon: const Icon(Symbols.add_rounded),
        );
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TransferSectionHeader(
              title: composing ? t.sendTab.nearbyDevices : labels.to,
              titleMaxLines: !composing && WorkspaceSurface.hasCompactHeight(context) ? 1 : null,
              actions: [?scanButton, add],
            ),
            if (devices.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                child: NearbyDevicesEmpty(
                  onConnect: composing && enabled ? () => connect(action: _DeviceAction.address) : null,
                  showHint: composing,
                ),
              )
            else if (composing)
              for (final device in devices)
                DeviceListTile(
                  device: device,
                  nameOverride: vm.displayName(device),
                  flat: true,
                  compact: true,
                  isFavorite: vm.favoriteDevices.containsDevice(device),
                  onDetailsTap: () => _deviceDetails(context, device),
                )
            else
              RecipientStrip(
                devices: devices,
                displayName: vm.displayName,
                isSelected: targets.contains,
                onToggle: targets.toggle,
                onDetails: (device) => _deviceDetails(context, device),
              ),
          ],
        );
      },
    );
  }
}

class _RecipientColumn extends StatelessWidget {
  const _RecipientColumn({required this.devices, this.actions, this.onRefresh});

  final Widget devices;
  final Widget? actions;
  final RefreshCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    final scroll = SingleChildScrollView(
      primary: false,
      physics: onRefresh == null ? null : const AlwaysScrollableScrollPhysics(),
      child: devices,
    );
    return Column(
      children: [
        Expanded(
          child: onRefresh == null ? scroll : RefreshIndicator(onRefresh: onRefresh!, child: scroll),
        ),
        if (actions != null) ...[const SizedBox(height: 8), actions!],
      ],
    );
  }
}

double _recipientHeight(BuildContext context) => kMinInteractiveDimension + RecipientStrip.height(context);

class _SendActions extends StatelessWidget {
  const _SendActions({required this.vm, required this.targets, required this.files, required this.onSend, this.pickOnSend = false});
  final SendTabVm vm;
  final _Recipients targets;
  final List<CrossFile> files;
  final VoidCallback? onSend;
  final bool pickOnSend;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: targets,
    builder: (context, selected, _) {
      final enabled = files.isNotEmpty && onSend != null;
      return TransferActions(
        recipientLabel: selected.isEmpty ? null : sendLabel(vm, selected),
        allowPicker: pickOnSend,
        onSubmit: enabled ? onSend : null,
        onLink: enabled ? () => WebSharePage.open(context, files) : null,
      );
    },
  );
}
