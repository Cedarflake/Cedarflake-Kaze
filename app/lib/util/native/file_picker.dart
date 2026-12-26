// Modified by Cedarflake for Kaze: launch Android media pickers with per-item access.
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart' show ImagePicker, ImageSource;
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/util/determine_image_type.dart';
import 'package:localsend_app/util/image_converter.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' as android;
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:pasteboard/pasteboard.dart';
import 'package:path/path.dart' as p;

export 'package:localsend_app/util/native/channel/android_channel.dart'
    show VisualMedia, contentUriMinSdk, pickDirectoryAndroid, readDirectoryAndroid, readFilesAndroid;

Future<XFile?> captureCameraPhoto() => ImagePicker().pickImage(source: ImageSource.camera);

Future<List<XFile>?> readLostCameraPhotos() async => (await ImagePicker().retrieveLostData()).files;

Future<List<String>?> pickAndroidDocumentUris({required String mimeType, android.VisualMedia? visualMedia}) =>
    visualMedia == null ? android.pickFilesAndroid(mimeType: mimeType) : android.pickVisualMediaAndroid(visualMedia);

Future<List<XFile>> pickPlatformFiles({required String mimeType}) {
  return openFiles(
    acceptedTypeGroups: mimeType == 'audio/*' && defaultTargetPlatform == TargetPlatform.iOS
        ? const [
            XTypeGroup(uniformTypeIdentifiers: ['public.audio']),
          ]
        : const [],
  );
}

/// Translate plugin-specific error codes without choosing UI copy. Keep the
/// original exception available to the caller for logging.
enum NativePickerFailure { cancelled, busy, pickerFailed, other }

NativePickerFailure classifyPickerFailure(Object error) {
  if (error is! PlatformException) return NativePickerFailure.other;
  return switch (error.code) {
    'CANCELED' => NativePickerFailure.cancelled,
    'BUSY' => NativePickerFailure.busy,
    'PICKER_FAILED' => NativePickerFailure.pickerFailed,
    _ => NativePickerFailure.other,
  };
}

/// Clipboard reading and conversion are host responsibilities. The selection
/// use case decides which result to append or replace and the UI reports empty.
sealed class ClipboardSelection {
  const ClipboardSelection();
}

final class ClipboardTextSelection extends ClipboardSelection {
  final String text;
  const ClipboardTextSelection(this.text);
}

final class ClipboardImageSelection extends ClipboardSelection {
  final Uint8List bytes;
  final String fileName;
  const ClipboardImageSelection(this.bytes, this.fileName);
}

final class ClipboardFileSelection extends ClipboardSelection {
  final List<XFile> files;
  const ClipboardFileSelection(this.files);
}

final class EmptyClipboardSelection extends ClipboardSelection {
  const EmptyClipboardSelection();
}

Future<ClipboardSelection> readClipboardSelection() async {
  const channel = MethodChannel('kaze/clipboard');
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    final data = await channel.invokeMapMethod<String, Object?>('readSelection');
    final files = (data?['files'] as List?)?.whereType<String>().where((path) => path.startsWith('content://')).toList();
    if (files != null && files.isNotEmpty) return ClipboardFileSelection(files.map((path) => XFile(path)).toList());
    final text = data?['text'];
    return text is String && text.isNotEmpty ? ClipboardTextSelection(text) : const EmptyClipboardSelection();
  }
  // A file list may also advertise a text description or image preview.
  // Treat only native file items as paths, never plaintext or web URLs.
  if (!kIsWeb && defaultTargetPlatform != TargetPlatform.iOS) {
    try {
      final files = defaultTargetPlatform == TargetPlatform.windows
          ? await channel.invokeListMethod<String>('readFiles') ?? const <String>[]
          : await Pasteboard.files();
      final paths = files.where(p.isAbsolute);
      if (paths.isNotEmpty) return ClipboardFileSelection(paths.map((file) => XFile(file)).toList());
    } on MissingPluginException {
      // Older platform implementations may support only text and images.
    }
  }
  final data = await Clipboard.getData(Clipboard.kTextPlain);
  if (data?.text != null) return ClipboardTextSelection(data!.text!);

  final image = await Pasteboard.image;
  if (image != null) {
    Uint8List currImage = image;
    String imageType = determineImageType(image);

    // Windows clipboard images can be large BMPs. Prefer PNG but preserve
    // the original bytes and type if conversion fails.
    if (imageType == 'bmp') {
      try {
        currImage = await convertBmpToPng(image);
        imageType = 'png';
      } catch (_) {}
    }

    final now = DateTime.now();
    final fileName =
        'clipboard_${now.year}-${now.month.twoDigitString}-${now.day.twoDigitString}_${now.hour.twoDigitString}-${now.minute.twoDigitString}.$imageType';
    return ClipboardImageSelection(currImage, fileName);
  }

  return const EmptyClipboardSelection();
}

Future<CrossFile> convertClipboardFile(XFile file) async {
  if (!file.path.startsWith('content://')) return CrossFileConverters.convertXFile(file, fromClipboard: true);
  final selected = await CrossFileConverters.convertFileInfo((await android.readFilesAndroid([file.path])).single);
  return selected.copyWith(fromClipboard: true);
}

extension on int {
  String get twoDigitString => toString().padLeft(2, '0');
}
