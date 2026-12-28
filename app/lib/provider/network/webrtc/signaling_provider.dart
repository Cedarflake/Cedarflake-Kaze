import 'dart:async';

import 'package:dart_mappable/dart_mappable.dart';
import 'package:localsend_app/model/transport/signaling_transport.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/webrtc/webrtc_receiver.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/security_provider.dart';
import 'package:localsend_app/provider/selection/selected_receiving_files_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transfer_presentation_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_isolates/constants.dart';
import 'package:refena_flutter/refena_flutter.dart';

part 'signaling_provider.mapper.dart';

/// WebRTC (and therefore the signaling connection) is disabled for now.
const webRTCEnabled = false;

@MappableClass()
class SignalingState with SignalingStateMappable {
  final List<String> signalingServers;
  final List<String> stunServers;
  final Map<String, LsSignalingConnection> connections;

  SignalingState({
    required this.signalingServers,
    required this.stunServers,
    required this.connections,
  });
}

final signalingProvider = ReduxProvider<SignalingService, SignalingState>((ref) {
  return SignalingService(
    persistence: ref.read(persistenceProvider),
  );
});

class SignalingService extends ReduxNotifier<SignalingState> {
  final PersistenceService _persistence;

  SignalingService({
    required this._persistence,
  });

  @override
  SignalingState init() {
    return SignalingState(
      signalingServers: _persistence.getSignalingServers() ?? ['wss://public.localsend.org/v1/ws'],
      stunServers: _persistence.getStunServers() ?? ['stun:stun.localsend.org:3478'],
      connections: {},
    );
  }
}

class SetupSignalingConnection extends ReduxAction<SignalingService, SignalingState> with GlobalActions {
  @override
  SignalingState reduce() {
    for (final signalingServer in state.signalingServers) {
      // ignore: discarded_futures
      global.dispatchAsync(_SetupSignalingConnection(signalingServer: signalingServer));
    }
    return state;
  }
}

/// Starts an endless running action.
class _SetupSignalingConnection extends AsyncGlobalAction {
  final String signalingServer;

  _SetupSignalingConnection({required this.signalingServer});

  @override
  Future<void> reduce() async {
    final settings = ref.read(settingsProvider);
    final deviceInfo = ref.read(deviceInfoProvider);

    // Temporary signing key remains wholly inside the native adapter.
    LsSignalingConnection? connection;
    final stream = await ref
        .read(signalingTransportProvider)
        .connect(
          uri: 'wss://public.localsend.org/v1/ws',
          signalingLabel: signalingServer,
          alias: settings.alias,
          version: protocolVersion,
          deviceInfo: deviceInfo,
          onConnection: (c) {
            connection = c;

            ref
                .redux(signalingProvider)
                .dispatch(
                  _SetConnectionAction(
                    signalingServer: signalingServer,
                    connection: c,
                  ),
                );
          },
        );

    try {
      await for (final message in stream) {
        switch (message) {
          case SignalingHello():
            for (final d in message.peers) {
              ref
                  .redux(nearbyDevicesProvider)
                  .dispatch(
                    RegisterSignalingDeviceAction(
                      d,
                    ),
                  );
            }
            break;
          case SignalingPeerJoined(peer: final peer):
          case SignalingPeerUpdated(peer: final peer):
            ref
                .redux(nearbyDevicesProvider)
                .dispatch(
                  RegisterSignalingDeviceAction(
                    peer,
                  ),
                );
            break;
          case SignalingPeerLeft():
            ref
                .redux(nearbyDevicesProvider)
                .dispatch(
                  UnregisterSignalingDeviceAction(
                    message.peerId,
                  ),
                );
            break;
          case SignalingIncomingOffer():
            final provider = ReduxProvider<WebRTCReceiveService, WebRTCReceiveState>((ref) {
              return WebRTCReceiveService(
                stunServers: ref.read(signalingProvider).stunServers,
                connection: connection!,
                offer: message.offer,
                settings: ref.read(settingsProvider),
                favorites: ref.read(favoritesProvider),
                key: ref.read(securityProvider),
                presentation: ref.read(transferPresentationProvider),
                selection: ref.notifier(selectedReceivingFilesProvider),
              );
            });

            await ref.redux(provider).dispatchAsync(AcceptOfferAction());
            break;
          case SignalingAnswer():
          case SignalingFailure():
        }
      }
    } finally {
      ref.redux(signalingProvider).dispatch(_RemoveConnectionAction(signalingServer: signalingServer));
    }

    return state;
  }
}

class _SetConnectionAction extends ReduxAction<SignalingService, SignalingState> {
  final String signalingServer;
  final LsSignalingConnection connection;

  _SetConnectionAction({
    required this.signalingServer,
    required this.connection,
  });

  @override
  SignalingState reduce() {
    return state.copyWith(
      connections: {
        ...state.connections,
        signalingServer: connection,
      },
    );
  }
}

class _RemoveConnectionAction extends ReduxAction<SignalingService, SignalingState> {
  final String signalingServer;

  _RemoveConnectionAction({required this.signalingServer});

  @override
  SignalingState reduce() {
    return state.copyWith(
      connections: {
        for (final entry in state.connections.entries)
          if (entry.key != signalingServer) entry.key: entry.value,
      },
    );
  }
}
