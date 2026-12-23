import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:refena_flutter/refena_flutter.dart';

final desktopRecipientProvider = NotifierProvider<DesktopRecipientService, DesktopRecipients>((_) => DesktopRecipientService());

class DesktopRecipients {
  const DesktopRecipients(this.fingerprints, [this.temporary = const []]);

  final Set<String> fingerprints;
  final List<Device> temporary;

  // Resolve against live discovery. An unverified peer is valid only for the
  // exact object selected by the user, never for a new peer at the same IP.
  bool contains(Device device) =>
      device.https && device.fingerprint.isNotEmpty ? fingerprints.contains(device.fingerprint) : temporary.any((item) => identical(item, device));

  List<Device> resolve(Iterable<Device> devices) => devices.where(contains).toList(growable: false);
}

class DesktopRecipientService extends Notifier<DesktopRecipients> {
  @override
  DesktopRecipients init() => DesktopRecipients(ref.read(persistenceProvider).getDesktopRecipients().toSet());

  Future<void> select(Device device, {bool selected = true}) async {
    if (state.contains(device) == selected) return;
    if (!device.https || device.fingerprint.isEmpty) {
      state = DesktopRecipients(state.fingerprints, [
        for (final item in state.temporary)
          if (!identical(item, device)) item,
        if (selected) device,
      ]);
      return;
    }
    final ids = {...state.fingerprints};
    if (selected) {
      ids.add(device.fingerprint);
    } else {
      ids.remove(device.fingerprint);
    }
    state = DesktopRecipients(Set.unmodifiable(ids), state.temporary);
    await ref.read(persistenceProvider).setDesktopRecipients(ids.toList());
  }
}
