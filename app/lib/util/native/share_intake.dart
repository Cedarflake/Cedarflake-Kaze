import 'package:localsend_app/model/share/android_channel.dart';
import 'package:localsend_app/model/share/share_intake_port.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' show AndroidShare;
import 'package:localsend_app/util/native/macos_channel.dart' as mac;
import 'package:share_handler/share_handler.dart';

class NativeShareIntake implements ShareIntakePort {
  NativeShareIntake({Stream<AndroidShareEvent> Function()? listenAndroid, ShareHandlerPlatform Function()? iosHandler})
    : _listenAndroid = listenAndroid ?? AndroidShare.listen,
      _iosHandler = iosHandler ?? (() => ShareHandlerPlatform.instance);

  final Stream<AndroidShareEvent> Function() _listenAndroid;
  final ShareHandlerPlatform Function() _iosHandler;

  @override
  Stream<AndroidShareEvent> listenAndroid() => _listenAndroid();

  @override
  IosShareFeed openIosFeed() => _NativeIosFeed(_iosHandler());

  @override
  Stream<List<String>> get macFiles => mac.pendingFilesStream;

  @override
  Stream<List<String>> get macStrings => mac.pendingStringsStream;

  @override
  Future<void> setupMacActivation({required Future<void> Function() onShowWindow}) => mac.setupMethodCallHandler(onShowWindow: onShowWindow);
}

class _NativeIosFeed implements IosShareFeed {
  const _NativeIosFeed(this._handler);
  final ShareHandlerPlatform _handler;

  @override
  Future<IosSharePayload?> initialMedia() async {
    final payload = await _handler.getInitialSharedMedia();
    return payload == null ? null : _decodeIosShare(payload);
  }

  @override
  Stream<IosSharePayload> get liveMedia => _handler.sharedMediaStream.map(_decodeIosShare);
}

IosSharePayload _decodeIosShare(SharedMedia payload) => IosSharePayload(
  content: payload.content,
  attachmentPaths: payload.attachments?.whereType<SharedAttachment>().map((attachment) => attachment.path) ?? const [],
);
