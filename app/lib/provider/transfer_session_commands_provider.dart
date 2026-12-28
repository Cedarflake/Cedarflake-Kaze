import 'package:localsend_app/feature/transfer/application/session_commands.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:refena_flutter/refena_flutter.dart';

final transferSessionCommandsProvider = Provider(
  (ref) => TransferSessionCommands(
    serverState: () => ref.read(serverProvider),
    sendStates: () => ref.read(sendProvider),
    cancelIncoming: (id) => ref.notifier(serverProvider).cancelSession(id),
    closeIncoming: (id) => ref.notifier(serverProvider).closeSession(id),
    cancelOutgoing: (id) => ref.notifier(sendProvider).cancelSession(id),
    closeOutgoing: (id) => ref.notifier(sendProvider).closeSession(id),
    setBackground: (id, background) => ref.notifier(sendProvider).setBackground(id, background),
    changeSendMode: (mode) => ref.notifier(settingsProvider).setSendMode(mode),
    archiveModeResults: (ids) => ref.notifier(sendProvider).archiveModeResults(ids),
  ),
);
