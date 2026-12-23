part of 'mobile_transfer.dart';

String _alias(SendTabVm vm, Device device) => vm.favoriteDevices.findDevice(device)?.alias ?? device.alias;

String _sendLabel(SendTabVm vm, List<Device> devices) => switch (devices.length) {
  0 => t.sendTab.chooseDevice,
  1 => t.sendTab.sendTo(device: _alias(vm, devices.first)),
  _ => t.sendTab.mobile.several(n: devices.length),
};

Future<void> _scan(BuildContext context) async {
  final current = context.read(nearbyDevicesProvider);
  if (current.runningFavoriteScan || current.runningIps.isNotEmpty) return;
  context.redux(nearbyDevicesProvider).dispatch(ClearFoundDevicesAction());
  await context.global.dispatchAsync(StartSmartScan());
}

class _Recipients extends ValueNotifier<List<Device>> {
  _Recipients() : super(const []);

  bool contains(Device device) => value.any((other) => other.fingerprint == device.fingerprint);

  void toggle(Device device) {
    value = contains(device) ? value.where((d) => d.fingerprint != device.fingerprint).toList() : [...value, device];
  }

  List<Device> available(SendTabVm vm) {
    final nearby = vm.nearbyDevices;
    return {
      for (final device in nearby.where(vm.favoriteDevices.containsDevice)) device.fingerprint: device,
      for (final device in nearby) device.fingerprint: device,
      for (final device in value)
        if (!nearby.any((d) => d.fingerprint == device.fingerprint)) device.fingerprint: device,
    }.values.toList();
  }
}

enum _DeviceAction { favorite, address, refresh, help }

Future<Device?> _newDevice(BuildContext context) async {
  final choice = await showTransferSheet<_DeviceAction>(
    context,
    SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (action, icon, text) in [
            (_DeviceAction.favorite, Symbols.star_rounded, t.dialogs.favoriteDialog.title),
            (_DeviceAction.address, Symbols.lan_rounded, t.sendTab.connectByIp),
            (_DeviceAction.refresh, Symbols.refresh_rounded, t.sendTab.scan),
            (_DeviceAction.help, Symbols.help_rounded, t.troubleshootPage.title),
          ])
            ListTile(leading: Icon(icon), title: Text(text), onTap: () => Navigator.pop(context, action)),
          const SizedBox(height: 12),
        ],
      ),
    ),
  );
  if (!context.mounted) return null;
  switch (choice) {
    case _DeviceAction.favorite:
      return showDialog<Device?>(context: context, animationStyle: KazeMotion.modal(context), builder: (_) => const FavoritesDialog());
    case _DeviceAction.address:
      return showDialog<Device?>(
        context: context,
        animationStyle: KazeMotion.modal(context),
        builder: (_) => const AddressInputDialog(preferIp: true),
      );
    case _DeviceAction.refresh:
      await _scan(context);
    case _DeviceAction.help:
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const TroubleshootPage()));
    case null:
      break;
  }
  return null;
}

void _deviceDetails(BuildContext context, Device device) {
  unawaited(Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => DeviceDetailsPage(device: device))));
}

class _ChooseRecipients extends StatelessWidget {
  const _ChooseRecipients({required this.targets});
  final _Recipients targets;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(sendTabVmProvider);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          _DeviceChoices(vm: vm, targets: targets),
          const SizedBox(height: 8),
          FilledButton(onPressed: () => Navigator.pop(context), child: Text(t.general.done)),
        ],
      ),
    );
  }
}

class _DeviceChoices extends StatelessWidget {
  const _DeviceChoices({required this.vm, required this.targets, this.onPick, this.inPane = false});
  final bool inPane;
  final SendTabVm vm;
  final _Recipients targets;
  final VoidCallback? onPick;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labels = t.sendTab.mobile;
    final composing = onPick != null;
    final scanning = context.watch(nearbyDevicesProvider.select((s) => s.runningFavoriteScan || s.runningIps.isNotEmpty));
    void select(Device device) {
      if (composing) {
        targets.value = [device];
        onPick!();
      } else {
        targets.toggle(device);
      }
    }

    return ValueListenableBuilder(
      valueListenable: targets,
      builder: (context, selected, _) {
        final devices = targets.available(vm);
        final add = IconButton(
          tooltip: labels.newDevice,
          onPressed: () async {
            final result = await _newDevice(context);
            if (context.mounted && result != null) select(result);
          },
          icon: const Icon(Symbols.add_rounded),
        );
        Widget empty() => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(scanning ? t.sendTab.scanning : t.sendTab.noDevices, style: theme.textTheme.titleMedium, textAlign: TextAlign.center),
            const SizedBox(height: 6),
            Text(
              t.sendTab.help,
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
          ],
        );
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TransferSectionHeader(
              title: composing ? t.sendTab.nearbyDevices : labels.to,
              titleMaxLines: !composing && WorkspaceSurface.hasCompactHeight(context) ? 1 : null,
              actions: [add],
            ),
            if (devices.isEmpty)
              Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16), child: empty())
            else if (composing || inPane)
              for (final device in devices)
                DeviceListTile(
                  device: device,
                  nameOverride: _alias(vm, device),
                  flat: true,
                  compact: true,
                  checked: composing ? null : targets.contains(device),
                  onTap: () => select(device),
                  onDetailsTap: () => _deviceDetails(context, device),
                )
            else
              _RecipientStrip(vm: vm, devices: devices, targets: targets),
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

double _recipientHeight(BuildContext context) => kMinInteractiveDimension + _RecipientStrip.height(context);

class _RecipientStrip extends StatelessWidget {
  const _RecipientStrip({required this.vm, required this.devices, required this.targets});

  static double height(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context);
    // The avatar and gap use 52 pixels. The label scales independently.
    return WorkspaceSurface.hasCompactHeight(context) ? 56 + scale.scale(16) : 58 + scale.scale(21);
  }

  final SendTabVm vm;
  final List<Device> devices;
  final _Recipients targets;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final scale = MediaQuery.textScalerOf(context);
    return SizedBox(
      key: const ValueKey('recipient-strip'),
      height: height(context),
      child: ListView.builder(
        primary: false,
        scrollDirection: Axis.horizontal,
        itemCount: devices.length,
        itemExtent: scale.scale(86).clamp(88, 144),
        itemBuilder: (context, index) {
          final device = devices[index];
          final active = targets.contains(device);
          final alias = _alias(vm, device);
          return Semantics(
            key: ValueKey(device.fingerprint),
            selected: active,
            child: TextButton(
              onPressed: () => targets.toggle(device),
              onLongPress: () => _deviceDetails(context, device),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
                foregroundColor: active ? colors.primary : colors.onSurface,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Badge(
                    isLabelVisible: active,
                    alignment: AlignmentDirectional.bottomEnd,
                    offset: const Offset(0, -16),
                    largeSize: 18,
                    padding: EdgeInsets.zero,
                    backgroundColor: colors.primary,
                    label: Icon(Symbols.check_rounded, size: 14, weight: 500, color: colors.onPrimary),
                    child: Material(
                      color: Colors.transparent,
                      shape: CircleBorder(side: BorderSide(width: 2, color: active ? colors.primary : Colors.transparent)),
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: DeviceAvatar(device: device),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    alias,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: active ? colors.primary : colors.onSurface,
                      fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SendActions extends StatelessWidget {
  const _SendActions({required this.vm, required this.targets, required this.files, required this.onSend});
  final SendTabVm vm;
  final _Recipients targets;
  final List<CrossFile> files;
  final VoidCallback? onSend;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: targets,
    builder: (context, selected, _) => Row(
      children: [
        IconButton.filledTonal(
          tooltip: t.sendTab.sendModes.link,
          style: IconButton.styleFrom(fixedSize: const Size.square(52)),
          icon: const Icon(Symbols.link_rounded),
          onPressed: files.isEmpty || onSend == null ? null : () => WebSharePage.open(context, files),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: FilledButton.icon(
            style: FilledButton.styleFrom(minimumSize: const Size(0, 52)),
            icon: const Icon(Symbols.send_rounded, size: 20, fill: 1),
            label: WorkspaceSurface.hasCompactHeight(context) && MediaQuery.textScalerOf(context).scale(14) > 21
                ? Text(t.sendTab.title, semanticsLabel: _sendLabel(vm, selected))
                : Text(_sendLabel(vm, selected), maxLines: 2, overflow: TextOverflow.ellipsis),
            onPressed: files.isEmpty || selected.isEmpty ? null : onSend,
          ),
        ),
      ],
    ),
  );
}
