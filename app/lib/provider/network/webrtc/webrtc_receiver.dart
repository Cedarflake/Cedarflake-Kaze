import 'package:dart_mappable/dart_mappable.dart';
import 'package:localsend_app/feature/transfer/application/receive_prompt.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/model/transport/signaling_transport.dart';
import 'package:localsend_app/provider/selection/selected_receiving_files_provider.dart';
import 'package:localsend_app/provider/transfer_presentation_provider.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart' as dart_model;
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:refena_flutter/refena_flutter.dart';

part 'webrtc_receiver.mapper.dart';

@MappableClass()
class WebRTCReceiveState with WebRTCReceiveStateMappable {
  final LsSignalingConnection connection;
  final WsServerSdpMessage offer;
  final RTCStatus? status;
  final RtcReceiveController? controller;
  final ReceiveSessionState? sessionState;

  const WebRTCReceiveState({
    required this.connection,
    required this.offer,
    required this.status,
    required this.controller,
    required this.sessionState,
  });
}

class WebRTCReceiveService extends ReduxNotifier<WebRTCReceiveState> {
  final List<String> _stunServers;
  final LsSignalingConnection _connection;
  final WsServerSdpMessage _offer;
  final StoredSecurityContext _key;
  final TransferPresentation _presentation;
  final SelectedReceivingFilesNotifier _selection;

  WebRTCReceiveService({
    required this._stunServers,
    required this._connection,
    required this._offer,
    required SettingsState settings,
    required List<FavoriteDevice> favorites,
    required this._key,
    required this._presentation,
    required this._selection,
  });

  @override
  WebRTCReceiveState init() {
    return WebRTCReceiveState(
      connection: _connection,
      offer: _offer,
      status: null,
      controller: null,
      sessionState: null,
    );
  }
}

class AcceptOfferAction extends AsyncReduxAction<WebRTCReceiveService, WebRTCReceiveState> {
  @override
  Future<WebRTCReceiveState> reduce() async {
    final controller = await state.connection.acceptOffer(
      stunServers: notifier._stunServers,
      offer: state.offer,
      identity: notifier._key,
    );

    controller.listenStatus().listen((status) {
      dispatch(_SetStatusAction(status));
    });

    return state.copyWith(
      controller: controller,
    );
  }

  @override
  void after() {
    // ignore: discarded_futures
    dispatchAsync(_AcceptOfferAction());
  }
}

class _AcceptOfferAction extends AsyncReduxAction<WebRTCReceiveService, WebRTCReceiveState> {
  @override
  Future<WebRTCReceiveState> reduce() async {
    final controller = state.controller;
    if (controller == null) {
      return state;
    }

    final convertedFiles = await controller.listenFiles();

    dispatch(_InitSessionState(convertedFiles));

    final vm = ViewProvider((ref) {
      final state = ref.watch(notifier.provider as ReduxProvider<WebRTCReceiveService, WebRTCReceiveState>);
      return ReceivePageVm(
        status: switch (state.status?.kind) {
          null => SessionStatus.waiting,
          WebRtcStatusKind.sdpExchanged => SessionStatus.waiting,
          WebRtcStatusKind.connected => SessionStatus.waiting,
          WebRtcStatusKind.pinRequired => SessionStatus.waiting,
          WebRtcStatusKind.tooManyAttempts => SessionStatus.tooManyAttempts,
          WebRtcStatusKind.declined => SessionStatus.declined,
          WebRtcStatusKind.sending => SessionStatus.sending,
          WebRtcStatusKind.finished => SessionStatus.finished,
          WebRtcStatusKind.error => SessionStatus.finishedWithErrors,
        },
        sender: state.offer.peer,
        showSenderInfo: true,
        files: convertedFiles,
        message: extractMessagePreview(convertedFiles),
        onAccept: () {},
        onDecline: () {},
        onClose: () {},
      );
    });

    notifier._selection.setFiles(convertedFiles);
    notifier._presentation.showStandaloneReceivePrompt(vm);

    return state.copyWith(
      controller: controller,
    );
  }
}

class _InitSessionState extends ReduxAction<WebRTCReceiveService, WebRTCReceiveState> {
  final List<dart_model.FileDto> files;

  _InitSessionState(this.files);

  @override
  WebRTCReceiveState reduce() {
    return state;
    // TODO
    // return state.copyWith(
    //   sessionState: ReceiveSessionState(
    //     sessionId: state.offer.sessionId,
    //     status: SessionStatus.waiting,
    //     sender: state.offer.peer,
    //     senderAlias: notifier._favorites.firstWhereOrNull((e) => e.fingerprint == notifier.info.fingerprint)?.alias ?? dto.info.alias,
    //     files: {
    //       for (final file in files)
    //         file.id: ReceivingFile(
    //           file: file,
    //           token: null,
    //           desiredName: null,
    //           path: null,
    //           savedToGallery: false,
    //           errorMessage: null,
    //         ),
    //     },
    //     startTime: null,
    //     endTime: null,
    //     destinationDirectory: destinationDir,
    //     cacheDirectory: cacheDir,
    //     saveToGallery: checkPlatformWithGallery() && settings.saveToGallery && dto.files.values.every((f) => !f.fileName.contains('/')),
    //     createdDirectories: {},
    //     responseHandler: streamController,
    //   ),
    // );
  }
}

class _SetStatusAction extends ReduxAction<WebRTCReceiveService, WebRTCReceiveState> {
  final RTCStatus status;

  _SetStatusAction(this.status);

  @override
  WebRTCReceiveState reduce() {
    return state.copyWith(
      status: status,
    );
  }
}
