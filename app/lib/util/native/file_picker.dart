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
import 'package:localsend_isolates/util/file_path_helper.dart';
import 'package:pasteboard/pasteboard.dart';
import 'package:uri_content/uri_content.dart';

export 'package:localsend_app/util/native/channel/android_channel.dart'
    show VisualMedia, contentUriMinSdk, pickDirectoryAndroid, readDirectoryAndroid, readFilesAndroid;

final _uriContent = UriContent();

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

  final files = await Pasteboard.files();
  if (files.isNotEmpty) return ClipboardFileSelection(files.map((e) => XFile(e)).toList());
  return const EmptyClipboardSelection();
}

Future<CrossFile> convertClipboardFile(XFile file) async {
  if (!file.path.startsWith('content://')) return CrossFileConverters.convertXFile(file);
  // Android clipboard content URI is resolved by its own provider.
  return CrossFile(
    name: file.name,
    fileType: file.name.guessFileType(),
    size: await _uriContent.getContentLength(Uri.parse(file.path)) ?? -1,
    path: file.path,
    thumbnail: null,
    asset: null,
    bytes: null,
    lastModified: null,
    lastAccessed: null,
  );
}

extension on int {
  String get twoDigitString => toString().padLeft(2, '0');
}
