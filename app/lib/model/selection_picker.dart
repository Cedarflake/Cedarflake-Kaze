import 'dart:typed_data';

import 'package:localsend_app/model/apk_source.dart';
import 'package:localsend_app/model/cross_file.dart';

enum PickerSourceKind { camera, albums, images, audio, videos, otherFiles, file, folder, media, text, app, clipboard }

enum PickerMediaKind { common, image, video }

enum PickerFeedback {
  cameraFailed,
  mediaFailed,
  pickerFailed,
  readFailed,
  unreadableSelection,
  permission,
  storageFull,
  emptyFolder,
  emptyClipboard,
  clipboardUnavailable,
}

enum PickerFailure { cancelled, busy, pickerFailed, permission, storageFull, readFailed, other }

/// Each native source is read lazily and sequentially when the application
/// commits the pick. The plugin handle and its conversion stay in the host.
typedef PickedFile = Future<CrossFile> Function();

sealed class PickedClipboard {
  const PickedClipboard();
}

final class PickedClipboardText extends PickedClipboard {
  const PickedClipboardText(this.text);
  final String text;
}

final class PickedClipboardImage extends PickedClipboard {
  const PickedClipboardImage(this.bytes, this.name);
  final Uint8List bytes;
  final String name;
}

final class PickedClipboardFiles extends PickedClipboard {
  const PickedClipboardFiles(this.files);
  final List<PickedFile> files;
}

final class PickedClipboardEmpty extends PickedClipboard {
  const PickedClipboardEmpty();
}

abstract interface class SelectionPickerHost {
  int get androidTreeMinSdk;
  Future<PickedFile?> capturePhoto();
  Future<List<PickedFile>?> recoverCameraPhotos();
  List<PickedFile> captureApplications(List<ApkSource> apps);
  Future<List<String>?> pickAndroidDocuments({required String mimeType, PickerMediaKind? media});
  Future<List<PickedFile>> readAndroidDocuments(List<String> uris);
  Future<List<PickedFile>> pickPlatformFiles({required String mimeType});
  Future<bool> requestLegacyStorage();
  Future<String?> pickAndroidTree();
  Future<List<PickedFile>> readAndroidTree(String tree);
  Future<String?> pickDirectory({required int? androidSdkInt});
  PickerFailure classifyFailure(Object error);
  Future<PickedClipboard> readClipboard();
}
