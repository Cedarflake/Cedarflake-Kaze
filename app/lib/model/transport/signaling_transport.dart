import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';

/// Dormant WebRTC transport contracts. SDP, opaque native handles and the
/// temporary signaling key remain within the adapter.
abstract interface class WebRtcOffer {
  Device get peer;
  String get sessionId;
}

enum WebRtcStatusKind { sdpExchanged, connected, pinRequired, tooManyAttempts, declined, sending, finished, error }

class WebRtcStatus {
  const WebRtcStatus(this.kind, {this.error});
  final WebRtcStatusKind kind;
  final String? error;

  @override
  bool operator ==(Object other) => other is WebRtcStatus && other.kind == kind && other.error == error;
  @override
  int get hashCode => Object.hash(kind, error);
}

abstract interface class WebRtcReceiveController {
  Stream<WebRtcStatus> listenStatus();
  Future<List<FileDto>> listenFiles();
}

abstract interface class WebRtcConnection {
  Future<WebRtcReceiveController> acceptOffer({
    required List<String> stunServers,
    required WebRtcOffer offer,
    required StoredSecurityContext identity,
  });
}

sealed class SignalingEvent {
  const SignalingEvent();
}

class SignalingHello extends SignalingEvent {
  SignalingHello({required this.client, required Iterable<Device> peers}) : peers = List.unmodifiable(peers);
  final Device client;
  final List<Device> peers;
}

class SignalingPeerJoined extends SignalingEvent {
  const SignalingPeerJoined(this.peer);
  final Device peer;
}

class SignalingPeerUpdated extends SignalingEvent {
  const SignalingPeerUpdated(this.peer);
  final Device peer;
}

class SignalingPeerLeft extends SignalingEvent {
  const SignalingPeerLeft(this.peerId);
  final String peerId;
}

class SignalingIncomingOffer extends SignalingEvent {
  const SignalingIncomingOffer(this.offer);
  final WebRtcOffer offer;
}

class SignalingAnswer extends SignalingEvent {
  const SignalingAnswer(this.answer);
  final WebRtcOffer answer;
}

class SignalingFailure extends SignalingEvent {
  const SignalingFailure(this.code);
  final int code;
}

abstract interface class SignalingTransport {
  Future<Stream<SignalingEvent>> connect({
    required String uri,
    required String signalingLabel,
    required String alias,
    required String version,
    required DeviceInfoResult deviceInfo,
    required void Function(WebRtcConnection) onConnection,
  });
}

// Names referenced by the existing generated state mappers. These aliases
// resolve to application contracts, NEVER to the old generated native types.
// Keep their source-generated mappers intact while WebRTC remains disabled.
typedef LsSignalingConnection = WebRtcConnection;
typedef WsServerSdpMessage = WebRtcOffer;
typedef RTCStatus = WebRtcStatus;
typedef RtcReceiveController = WebRtcReceiveController;
