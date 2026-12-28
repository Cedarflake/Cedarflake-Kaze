// Modified by Cedarflake for Kaze: track the sessions started by an Android share.
import 'package:flutter/foundation.dart';
import 'package:localsend_app/feature/clipboard/application/clipboard_sync.dart';
import 'package:localsend_app/feature/history/application/outgoing_history_recorder.dart';
import 'package:localsend_app/feature/selection/application/source_references.dart';
import 'package:localsend_app/feature/transfer/application/outgoing_sessions.dart';
import 'package:localsend_app/feature/transfer/application/outgoing_transfer_workflow.dart';
import 'package:localsend_app/feature/transfer/application/transfer_feedback.dart';
import 'package:localsend_app/feature/transfer/application/transfer_progress.dart';
import 'package:localsend_app/feature/transfer/application/transfer_progress_reporter.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/send_mode.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_app/model/transport/discovery_transport.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_app/model/transport/upload_transport.dart';
import 'package:localsend_app/provider/clipboard_provider.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/selection/desktop_recipient_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/selection/selection_services_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transfer_presentation_provider.dart';
import 'package:localsend_app/provider/transfer_services_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:refena_flutter/refena_flutter.dart';

final sendProvider = NotifierProvider<SendNotifier, Map<String, SendSessionState>>((ref) {
  return SendNotifier();
});

final outgoingSessionsProvider = Provider<OutgoingSessions>((ref) {
  final sender = ref.notifier(sendProvider);
  return sender;
});

class SendNotifier extends Notifier<Map<String, SendSessionState>> with OutgoingTransferWorkflow {
  SendNotifier({
    this.uploadIdleTimeout = const Duration(seconds: 90),
    this.uploadPublicationTimeout = const Duration(minutes: 12),
    this.remoteRetirementTimeout = const Duration(seconds: 8),
  });

  @override
  final Duration uploadIdleTimeout;
  @override
  final Duration uploadPublicationTimeout;
  @override
  final Duration remoteRetirementTimeout;

  @override
  Map<String, SendSessionState> init() {
    return {};
  }

  /// The debug observer stringifies the state on every change,
  /// so large file maps must be summarized to keep transfers responsive in debug mode.
  @override
  String describeState(Map<String, SendSessionState> state) {
    if (state.values.every((session) => session.files.length <= 10)) {
      return state.toString();
    }
    return state.map((sessionId, session) {
      if (session.files.length <= 10) {
        return MapEntry(sessionId, session.toString());
      }
      return MapEntry(
        sessionId,
        session.copyWith(files: {}).toString().replaceFirst('files: {}', 'files: <${session.files.length} files>'),
      );
    }).toString();
  }

  @override
  Map<String, SendSessionState> get outgoing => state;
  @override
  void publishOutgoing(SendSessionState session) => state = {...state, session.sessionId: session};
  @override
  void forgetOutgoing(String id) => state = {...state}..remove(id);

  @override
  PeerTransport get peers => ref.read(httpProvider);
  @override
  UploadTransport get uploads => ref.read(uploadTransportProvider);
  @override
  DiscoveryTransport get discovery => ref.read(discoveryTransportProvider);
  @override
  TransferProgressStore get fileProgress => ref.read(fileTransferProvider);
  @override
  TransferProgressReporter get progressReporter => ref.read(transferProgressReporterProvider);
  @override
  TransferNotifications get notifications => ref.read(transferNotificationsProvider);
  @override
  OutgoingHistoryRecorder get historyRecorder => ref.read(outgoingHistoryProvider);
  @override
  SendFeedback get sendFeedback => ref.read(transferPresentationProvider);
  @override
  Device get localDevice => ref.read(deviceFullInfoProvider);
  @override
  ClipboardSync get clipboard => ref.notifier(clipboardPeersProvider).sync;
  @override
  SourceReferences get sourcesInUse => ref.read(sourceReferencesProvider);
  @override
  bool get checksumsEnabled => ref.read(settingsProvider).createChecksums;
  @override
  bool get mobileWorkspace => checkPlatform([TargetPlatform.android, TargetPlatform.iOS]) && !ref.read(tvProvider);
  @override
  bool get inlineWorkspace => checkPlatformIsDesktop() || mobileWorkspace;
  @override
  SendMode get sendMode => ref.read(settingsProvider).sendMode;
  @override
  Future<bool> validateClipboard(List<CrossFile> files, {required bool Function() active}) =>
      ref.notifier(clipboardPeersProvider).validate(files, active: active);
  @override
  Future<void> rememberDelivered(Device target) => ref.notifier(desktopRecipientProvider).rememberDelivered(target);
  @override
  void removeStaleSources(Set<CrossFile> missing) => ref.redux(selectedSendingFilesProvider).dispatch(RemoveStaleClipboardFiles(missing));
  @override
  void clearOriginalDraft(List<CrossFile> draft) {
    if (identical(ref.read(selectedSendingFilesProvider), draft)) {
      ref.redux(selectedSendingFilesProvider).dispatch(ClearSelectionAction.afterTransfer(allowUndo: true));
    }
  }

  @override
  void dispose() {
    disposeOutgoing();
    super.dispose();
  }
}
