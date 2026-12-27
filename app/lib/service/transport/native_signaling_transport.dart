import 'package:localsend_app/model/transport/signaling_transport.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:localsend_isolates/rust/api/crypto.dart' as crypto;
import 'package:localsend_isolates/rust/api/model.dart' as rust;
import 'package:localsend_isolates/rust/api/webrtc.dart' as native;
import 'package:localsend_isolates/util/rust.dart';

class NativeSignalingTransport implements SignalingTransport {
  const NativeSignalingTransport();

  @override
  Future<Stream<SignalingEvent>> connect({
    required String uri,
    required String signalingLabel,
    required String alias,
    required String version,
    required DeviceInfoResult deviceInfo,
    required void Function(WebRtcConnection) onConnection,
  }) async {
    // Preserve ephemeral key generation. Its private material is never
    // returned to the application or emitted to diagnostic output.
    final key = await crypto.generateKeyPair();
    return native
        .connect(
          uri: uri,
          info: native.ProposingClientInfo(
            alias: alias,
            version: version,
            deviceModel: deviceInfo.deviceModel,
            deviceType: deviceInfo.deviceType.toRust(),
          ),
          privateKey: key.privateKey,
          onConnection: (connection) => onConnection(NativeWebRtcConnection(connection)),
        )
        .map((message) => projectSignalingEvent(message, signalingLabel));
  }
}

class NativeWebRtcOffer implements WebRtcOffer {
  NativeWebRtcOffer(this._native, String label) : peer = _peerDevice(_native.peer, label);

  final native.WsServerSdpMessage _native;
  @override
  final Device peer;
  @override
  String get sessionId => _native.sessionId;

  @override
  bool operator ==(Object other) => other is NativeWebRtcOffer && other._native == _native && other.peer == peer;
  @override
  int get hashCode => Object.hash(_native, peer);
}

class NativeWebRtcConnection implements WebRtcConnection {
  const NativeWebRtcConnection(this._native);
  final native.LsSignalingConnection _native;

  @override
  Future<WebRtcReceiveController> acceptOffer({
    required List<String> stunServers,
    required WebRtcOffer offer,
    required StoredSecurityContext identity,
  }) async {
    if (offer is! NativeWebRtcOffer) throw ArgumentError('Offer must belong to the native signaling transport');
    final received = await _native.acceptOffer(stunServers: stunServers, offer: offer._native, privateKey: identity.privateKey);
    return _NativeWebRtcReceiver(received);
  }
}

class _NativeWebRtcReceiver implements WebRtcReceiveController {
  const _NativeWebRtcReceiver(this._native);
  final native.RtcReceiveController _native;

  @override
  Stream<WebRtcStatus> listenStatus() => _native.listenStatus().map(projectWebRtcStatus);

  @override
  Future<List<FileDto>> listenFiles() async => (await _native.listenFiles()).map(projectWebRtcFile).toList();
}

/// Exhaustive native-event projection retains session/peer identities, and
/// SDP remains opaque inside its native offer handle.
SignalingEvent projectSignalingEvent(native.WsServerMessage message, String label) => switch (message) {
  native.WsServerMessage_Hello(:final client, :final peers) => SignalingHello(
    client: _peerDevice(client, label),
    peers: peers.map((peer) => _peerDevice(peer, label)),
  ),
  native.WsServerMessage_Join(:final peer) => SignalingPeerJoined(_peerDevice(peer, label)),
  native.WsServerMessage_Update(:final peer) => SignalingPeerUpdated(_peerDevice(peer, label)),
  native.WsServerMessage_Left(:final peerId) => SignalingPeerLeft(peerId.uuid),
  native.WsServerMessage_Offer(:final field0) => SignalingIncomingOffer(NativeWebRtcOffer(field0, label)),
  native.WsServerMessage_Answer(:final field0) => SignalingAnswer(NativeWebRtcOffer(field0, label)),
  native.WsServerMessage_Error(:final code) => SignalingFailure(code),
};

Device _peerDevice(native.ClientInfo peer, String label) => Device(
  signalingId: peer.id.uuid,
  ip: null,
  version: peer.version,
  port: -1,
  https: false,
  fingerprint: peer.token,
  alias: peer.alias,
  deviceModel: peer.deviceModel,
  deviceType: peer.deviceType?.toDart() ?? DeviceType.desktop,
  download: false,
  channels: [SignalingChannel(signalingServer: label)],
);

WebRtcStatus projectWebRtcStatus(native.RTCStatus status) => switch (status) {
  native.RTCStatus_SdpExchanged() => const WebRtcStatus(WebRtcStatusKind.sdpExchanged),
  native.RTCStatus_Connected() => const WebRtcStatus(WebRtcStatusKind.connected),
  native.RTCStatus_PinRequired() => const WebRtcStatus(WebRtcStatusKind.pinRequired),
  native.RTCStatus_TooManyAttempts() => const WebRtcStatus(WebRtcStatusKind.tooManyAttempts),
  native.RTCStatus_Declined() => const WebRtcStatus(WebRtcStatusKind.declined),
  native.RTCStatus_Sending() => const WebRtcStatus(WebRtcStatusKind.sending),
  native.RTCStatus_Finished() => const WebRtcStatus(WebRtcStatusKind.finished),
  native.RTCStatus_Error(:final field0) => WebRtcStatus(WebRtcStatusKind.error, error: field0),
};

// Preserve the existing dormant WebRTC preview's file conversion, including
// its deliberately unset checksum. This is not the active HTTP grant path.
FileDto projectWebRtcFile(rust.FileDto file) => FileDto(
  id: file.id,
  fileName: file.fileName,
  size: file.size.toInt(),
  fileType: decodeFromMime(file.fileType),
  hash: null,
  preview: file.preview,
  metadata: file.metadata == null ? null : FileMetadata(lastModified: file.metadata!.modified, lastAccessed: file.metadata!.accessed),
);
