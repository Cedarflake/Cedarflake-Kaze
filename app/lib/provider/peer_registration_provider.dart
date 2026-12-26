import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/service/network/peer_registration.dart';
import 'package:refena_flutter/refena_flutter.dart';

final peerRegistrationProvider = Provider(
  (ref) => PeerRegistrationService(
    https: () => ref.read(settingsProvider).https,
    sender: () => ref.read(deviceFullInfoProvider),
    transport: () => ref.read(httpProvider),
  ),
);
