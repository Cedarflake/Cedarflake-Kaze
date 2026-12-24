import 'package:localsend_app/model/recipient_selection.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:refena_flutter/refena_flutter.dart';

final desktopRecipientProvider = NotifierProvider<DesktopRecipientService, RecipientSelection>((_) => DesktopRecipientService());

class DesktopRecipientService extends Notifier<RecipientSelection> {
  @override
  RecipientSelection init() => RecipientSelection(ref.read(persistenceProvider).getDesktopRecipients().toSet());

  Future<void> select(Device device, {bool selected = true}) => replace(state.withDevice(device, selected: selected));

  Future<void> replace(RecipientSelection next) async {
    if (identical(state, next)) return;
    final persist = !identical(state.fingerprints, next.fingerprints);
    state = next;
    if (persist) await ref.read(persistenceProvider).setDesktopRecipients(next.fingerprints.toList());
  }
}
