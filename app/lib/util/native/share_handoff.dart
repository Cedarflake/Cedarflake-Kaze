import 'package:localsend_app/model/share/share_handoff_port.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' show AndroidShare;
import 'package:localsend_isolates/util/foreground_service.dart';

class NativeShareHandoff implements ShareHandoffPort {
  const NativeShareHandoff();

  @override
  Future<bool> reserve() => AndroidShare.beginSend();

  @override
  Future<bool> promote() => AndroidShare.promoteToHome();

  @override
  Future<void> release() => AndroidShare.endSend();

  @override
  Future<void> returnToSource() => AndroidShare.returnToSource();

  @override
  Future<void> backgroundTransfer() => AndroidShare.backgroundTransfer();

  @override
  Future<bool> settleForeground() => ForegroundService.settleStart();
}
