import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:refena_flutter/refena_flutter.dart';

final desktopRecipientProvider = NotifierProvider<DesktopRecipientService, DesktopRecipients>((_) => DesktopRecipientService());

class DesktopRecipients {
  const DesktopRecipients(this.fingerprints, [this.temporary = const []]);

  factory DesktopRecipients.fromDevices(Iterable<Device> devices) {
    final fingerprints = <String>{};
    final temporary = <Device>[];
    for (final device in devices) {
      if (_rememberable(device)) {
        fingerprints.add(device.fingerprint);
      } else {
        temporary.add(device);
      }
    }
    return DesktopRecipients(Set.unmodifiable(fingerprints), List.unmodifiable(temporary));
  }

  final Set<String> fingerprints;
  final List<Device> temporary;

  static bool _rememberable(Device device) => device.https && device.fingerprint.isNotEmpty;

  // Resolve against live discovery. An unverified peer is valid only for the
  // exact object selected by the user, never for a new peer at the same IP.
  bool contains(Device device) =>
      _rememberable(device) ? fingerprints.contains(device.fingerprint) : temporary.any((item) => identical(item, device));

  List<Device> resolve(Iterable<Device> devices) => devices.where(contains).toList(growable: false);

  DesktopRecipients withDevice(Device device, {required bool selected}) {
    if (contains(device) == selected) return this;
    if (!_rememberable(device)) {
      return DesktopRecipients(fingerprints, [
        for (final item in temporary)
          if (!identical(item, device)) item,
        if (selected) device,
      ]);
    }
    final ids = {...fingerprints};
    if (selected) {
      ids.add(device.fingerprint);
    } else {
      ids.remove(device.fingerprint);
    }
    return DesktopRecipients(Set.unmodifiable(ids), temporary);
  }
}

class DesktopRecipientService extends Notifier<DesktopRecipients> {
  @override
  DesktopRecipients init() => DesktopRecipients(ref.read(persistenceProvider).getDesktopRecipients().toSet());

  Future<void> select(Device device, {bool selected = true}) => replace(state.withDevice(device, selected: selected));

  Future<void> replace(DesktopRecipients next) async {
    if (identical(state, next)) return;
    final persist = !identical(state.fingerprints, next.fingerprints);
    state = next;
    if (persist) await ref.read(persistenceProvider).setDesktopRecipients(next.fingerprints.toList());
  }
}
