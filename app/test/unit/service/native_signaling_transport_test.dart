import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/model/transport/signaling_transport.dart';
import 'package:localsend_app/provider/network/webrtc/signaling_provider.dart';
import 'package:localsend_app/service/transport/native_signaling_transport.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:localsend_isolates/rust/api/model.dart' as rust;
import 'package:localsend_isolates/rust/api/webrtc.dart' as native;
import 'package:uuid/uuid.dart';

final _peerId = UuidValue.fromString('00000000-0000-4000-8000-000000000001');
final _peer = native.ClientInfo(
  id: _peerId,
  alias: 'fixture',
  version: '2.2',
  deviceModel: 'synthetic',
  deviceType: rust.DeviceType.mobile,
  token: 'peer-token',
);
final _offer = native.WsServerSdpMessage(peer: _peer, sessionId: 'fixture-session', sdp: 'synthetic-offer-not-a-real-network-operation');
final _file = rust.FileDto(
  id: 'file',
  fileName: 'fixture.png',
  size: BigInt.from(123),
  fileType: 'image/png',
  sha256: 'legacy-webrtc-hash',
  preview: 'preview',
  metadata: const rust.FileMetadata(modified: '2020-01-01T01:02:03.123456789Z'),
);

class _NativeReceiver extends Fake implements native.RtcReceiveController {
  @override
  Stream<native.RTCStatus> listenStatus() => Stream.fromIterable([const native.RTCStatus.sending(), const native.RTCStatus.error('fixture error')]);

  @override
  Future<List<rust.FileDto>> listenFiles() async => [_file];
}

class _NativeConnection extends Fake implements native.LsSignalingConnection {
  int accepts = 0;
  @override
  Future<native.RtcReceiveController> acceptOffer({
    required List<String> stunServers,
    required native.WsServerSdpMessage offer,
    required String privateKey,
    native.ExpectingPublicKey? expectingPublicKey,
    native.PinConfig? pin,
  }) async {
    accepts++;
    expect(stunServers, ['synthetic-stun']);
    expect(offer, same(_offer));
    expect(privateKey, 'synthetic-test-key');
    expect(expectingPublicKey, isNull);
    expect(pin, isNull);
    return _NativeReceiver();
  }
}

void main() {
  // No signaling connect test: WebRTC is disabled, and this suite never
  // contacts signaling/STUN or generates/prints temporary private material.
  test('dormant signaling feature stays disabled; every projected event retains peer and session identity', () {
    expect(webRTCEnabled, isFalse);
    const label = 'selected-signaling-label';
    final hello = projectSignalingEvent(native.WsServerMessage.hello(client: _peer, peers: [_peer]), label) as SignalingHello;
    final peer = hello.peers.single;
    expect(
      (peer.signalingId, peer.alias, peer.version, peer.deviceModel, peer.deviceType, peer.fingerprint),
      (_peerId.uuid, 'fixture', '2.2', 'synthetic', DeviceType.mobile, 'peer-token'),
    );
    expect((peer.ip, peer.port, peer.https, peer.download), (null, -1, false, false));
    expect((peer.channels.single as SignalingChannel).signalingServer, label);
    expect(hello.client, peer);
    expect((projectSignalingEvent(native.WsServerMessage.join(peer: _peer), label) as SignalingPeerJoined).peer, peer);
    expect((projectSignalingEvent(native.WsServerMessage.update(peer: _peer), label) as SignalingPeerUpdated).peer, peer);
    expect((projectSignalingEvent(native.WsServerMessage.left(peerId: _peerId), label) as SignalingPeerLeft).peerId, _peerId.uuid);
    final offer = (projectSignalingEvent(native.WsServerMessage.offer(_offer), label) as SignalingIncomingOffer).offer;
    expect((offer.peer, offer.sessionId), (peer, 'fixture-session'));
    final answer = (projectSignalingEvent(native.WsServerMessage.answer(_offer), label) as SignalingAnswer).answer;
    expect((answer.peer, answer.sessionId), (peer, 'fixture-session'));
    expect((projectSignalingEvent(const native.WsServerMessage.error(code: 7), label) as SignalingFailure).code, 7);
  });

  test('all native WebRTC status variants preserve their semantic identity and error detail', () {
    for (final (status, kind) in [
      (const native.RTCStatus.sdpExchanged(), WebRtcStatusKind.sdpExchanged),
      (const native.RTCStatus.connected(), WebRtcStatusKind.connected),
      (const native.RTCStatus.pinRequired(), WebRtcStatusKind.pinRequired),
      (const native.RTCStatus.tooManyAttempts(), WebRtcStatusKind.tooManyAttempts),
      (const native.RTCStatus.declined(), WebRtcStatusKind.declined),
      (const native.RTCStatus.sending(), WebRtcStatusKind.sending),
      (const native.RTCStatus.finished(), WebRtcStatusKind.finished),
    ]) {
      expect(projectWebRtcStatus(status), WebRtcStatus(kind));
    }
    expect(projectWebRtcStatus(const native.RTCStatus.error('fixture')), const WebRtcStatus(WebRtcStatusKind.error, error: 'fixture'));
  });

  test('opaque offer and native receiver adapter forward the exact synthetic SDP, selected STUN and metadata without exposing raw types', () async {
    final nativeConnection = _NativeConnection();
    final connection = NativeWebRtcConnection(nativeConnection);
    final offer = (projectSignalingEvent(native.WsServerMessage.offer(_offer), 'label') as SignalingIncomingOffer).offer;
    const identity = StoredSecurityContext(
      privateKey: 'synthetic-test-key',
      publicKey: 'fixture',
      certificate: 'fixture',
      certificateHash: 'fixture',
    );
    final receiver = await connection.acceptOffer(stunServers: ['synthetic-stun'], offer: offer, identity: identity);
    expect(nativeConnection.accepts, 1);
    expect(await receiver.listenStatus().toList(), [
      const WebRtcStatus(WebRtcStatusKind.sending),
      const WebRtcStatus(WebRtcStatusKind.error, error: 'fixture error'),
    ]);
    final file = (await receiver.listenFiles()).single;
    expect((file.id, file.fileName, file.size, file.fileType, file.preview), ('file', 'fixture.png', 123, FileType.image, 'preview'));
    expect(file.hash, isNull, reason: 'retain the existing dormant WebRTC preview policy');
    expect(file.metadata?.lastModified, '2020-01-01T01:02:03.123456789Z');
  });
}
