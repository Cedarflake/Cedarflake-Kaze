import 'package:localsend_isolates/model/device.dart';

class RecipientSelection {
  const RecipientSelection(this.fingerprints, [this.temporary = const []]);

  factory RecipientSelection.fromDevices(Iterable<Device> devices) {
    final fingerprints = <String>{};
    final temporary = <Device>[];
    for (final device in devices) {
      if (_rememberable(device)) {
        fingerprints.add(device.fingerprint);
      } else {
        temporary.add(device);
      }
    }
    return RecipientSelection(Set.unmodifiable(fingerprints), List.unmodifiable(temporary));
  }

  final Set<String> fingerprints;
  final List<Device> temporary;

  static bool _rememberable(Device device) => device.https && device.fingerprint.isNotEmpty;

  // Resolve against live discovery. An unverified peer is valid only for the
  // exact object selected by the user, never for a new peer at the same IP.
  bool contains(Device device) =>
      _rememberable(device) ? fingerprints.contains(device.fingerprint) : temporary.any((item) => identical(item, device));

  List<Device> resolve(Iterable<Device> devices) => devices.where(contains).toList(growable: false);

  RecipientSelection withDevice(Device device, {required bool selected}) {
    if (contains(device) == selected) return this;
    if (!_rememberable(device)) {
      return RecipientSelection(fingerprints, [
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
    return RecipientSelection(Set.unmodifiable(ids), temporary);
  }
}
