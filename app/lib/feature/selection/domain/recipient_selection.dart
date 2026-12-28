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

  static bool _rememberable(Device device) => device.https && device.fingerprint.trim().isNotEmpty;

  static bool sameDevice(Device selected, Device candidate) =>
      _rememberable(selected) ? _rememberable(candidate) && selected.fingerprint == candidate.fingerprint : identical(selected, candidate);

  static Device? resolveOne(Device selected, Iterable<Device> live) => live.where((candidate) => sameDevice(selected, candidate)).singleOrNull;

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

/// Mobile preselection follows one remembered peer until the first explicit
/// choice, including an empty choice. A refresh may update an address without
/// changing the identities displayed when the user confirmed the send.
final class RecipientDraft {
  const RecipientDraft() : devices = const [], _automatic = true;

  RecipientDraft.selected(Iterable<Device> selection) : devices = List.unmodifiable(selection), _automatic = false;

  RecipientDraft._(this.devices, this._automatic);

  final List<Device> devices;
  final bool _automatic;

  bool contains(Device device) => devices.any((current) => RecipientSelection.sameDevice(current, device));

  RecipientDraft select(Device device) => RecipientDraft.selected([
    for (final current in devices) RecipientSelection.sameDevice(current, device) ? device : current,
    if (!contains(device)) device,
  ]);

  RecipientDraft toggle(Device device) =>
      contains(device) ? RecipientDraft.selected(devices.where((current) => !RecipientSelection.sameDevice(current, device))) : select(device);

  ({RecipientDraft draft, bool confirmed}) refresh(RecipientSelection memory, Iterable<Device> live) {
    final selected = RecipientSelection.fromDevices(devices);
    final requested = _automatic
        ? (memory.fingerprints.length == 1 ? RecipientSelection(memory.fingerprints) : const RecipientSelection({}))
        : selected;
    final next = requested.resolve(live);
    final confirmed = next.length == devices.length && next.every(selected.contains);
    if (confirmed && next.indexed.every((entry) => identical(entry.$2, devices[entry.$1]))) {
      return (draft: this, confirmed: true);
    }
    return (draft: RecipientDraft._(List.unmodifiable(next), _automatic), confirmed: confirmed);
  }
}
