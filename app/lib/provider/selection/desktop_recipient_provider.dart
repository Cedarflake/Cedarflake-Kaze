import 'package:localsend_app/feature/selection/domain/recipient_selection.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:refena_flutter/refena_flutter.dart';

final desktopRecipientProvider = NotifierProvider<DesktopRecipientService, RecipientSelection>((_) => DesktopRecipientService());

class DesktopRecipientService extends Notifier<RecipientSelection> {
  @override
  RecipientSelection init() => RecipientSelection(ref.read(persistenceProvider).getDesktopRecipients().toSet());

  Future<void> select(Device device, {bool selected = true}) => replace(state.withDevice(device, selected: selected));

  /// The mobile app remembers only its last successful authenticated peer.
  /// Preferences are local to each installation. Reuse the same storage
  /// without changing the desktop's manual selection behavior.
  Future<void> rememberDelivered(Device device) async {
    final ids = RecipientSelection.fromDevices([device]).fingerprints;
    if (state.temporary.isEmpty && state.fingerprints.length == ids.length && state.fingerprints.containsAll(ids)) return;
    await replace(RecipientSelection(ids));
  }

  Future<void> replace(RecipientSelection next) async {
    if (identical(state, next)) return;
    final persist = !identical(state.fingerprints, next.fingerprints);
    state = next;
    if (persist) await ref.read(persistenceProvider).setDesktopRecipients(next.fingerprints.toList());
  }
}
