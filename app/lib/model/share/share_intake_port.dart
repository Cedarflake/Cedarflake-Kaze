import 'package:localsend_app/model/share/android_channel.dart';

/// iOS plugin payload reduced to the application-visible source paths and
/// message. Native attachment conversion still owns file metadata.
class IosSharePayload {
  IosSharePayload({required this.content, required Iterable<String> attachmentPaths}) : attachmentPaths = List.unmodifiable(attachmentPaths);
  final String? content;
  final List<String> attachmentPaths;
}

/// One feed instance per mount, so initial and live payloads use the same
/// plugin instance without leaking it to application coordination.
abstract interface class IosShareFeed {
  Future<IosSharePayload?> initialMedia();
  Stream<IosSharePayload> get liveMedia;
}

abstract interface class ShareIntakePort {
  Stream<AndroidShareEvent> listenAndroid();
  IosShareFeed openIosFeed();
  Stream<List<String>> get macFiles;
  Stream<List<String>> get macStrings;
  Future<void> setupMacActivation({required Future<void> Function() onShowWindow});
}
