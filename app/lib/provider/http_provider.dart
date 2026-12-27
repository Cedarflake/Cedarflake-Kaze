import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_app/provider/security_provider.dart';
import 'package:localsend_app/service/transport/native_peer_transport.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Compose the peer transport using the current identity. Native clients and
/// credentials are not exposed to application actions.
final httpProvider = ViewProvider<PeerTransport>((ref) => NativePeerTransport.forIdentity(ref.watch(securityProvider)));
