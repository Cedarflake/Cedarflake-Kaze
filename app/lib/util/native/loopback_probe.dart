import 'dart:io';

/// A failed connection throws exactly as before; the application decides
/// whether it must restart the listener.
Future<void> probeLocalListener(int port) async {
  final socket = await Socket.connect(InternetAddress.loopbackIPv4, port, timeout: const Duration(seconds: 1));
  socket.destroy();
}
