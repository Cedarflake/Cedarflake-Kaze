import 'dart:typed_data';

import 'package:localsend_app/model/apk_source.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:logging/logging.dart';

final _logger = Logger('FilePickerHelper');

enum PickerFeedback { cameraFailed, pickerFailed, unreadableSelection, permission, emptyFolder, emptyClipboard, clipboardUnavailable }

/// A captured loading effect retains the original navigator even while the
/// native picker is visible. The UI presents it; the workflow owns its work.
abstract interface class PickerLoading {
  Future<T> during<T>(Future<T> work);
}

abstract interface class PickerPresentation {
  bool get active;
  PickerLoading captureLoading();
  Future<void> feedback(PickerFeedback feedback);
  Future<List<PickedFile>?> promptMedia(PickerMediaKind kind);
  Future<String?> promptText();
  Future<void> promptApk();
}

class SelectionPickerWorkflow {
  const SelectionPickerWorkflow({
    required this.host,
    required this.isAndroid,
    required this.replaceDesktop,
    required this.derivedAndroidSdk,
    required this.rawAndroidSdk,
    required this.commitFiles,
    required this.commitDirectory,
    required this.commitText,
    required this.commitClipboardImage,
  });

  final SelectionPickerHost host;
  final bool Function() isAndroid;
  // Phones combine sources; desktops replace after a successful pick.
  final bool Function() replaceDesktop;
  final int? Function() derivedAndroidSdk;
  final int? Function() rawAndroidSdk;
  final Future<void> Function(List<PickedFile> files, {required bool replace}) commitFiles;
  final Future<void> Function(String path, {required bool replace}) commitDirectory;
  final void Function(String text, {required bool replace, required bool fromClipboard}) commitText;
  final void Function(Uint8List bytes, String name, {required bool replace}) commitClipboardImage;

  Future<void> pick(PickerSourceKind source, PickerPresentation presentation) async {
    switch (source) {
      case PickerSourceKind.camera:
        await _takePhoto(presentation);
      case PickerSourceKind.audio:
        await _pickFiles(presentation, mimeType: 'audio/*');
      case PickerSourceKind.otherFiles:
      case PickerSourceKind.file:
        await _pickFiles(presentation);
      case PickerSourceKind.folder:
        await _pickFolder(presentation);
      case PickerSourceKind.albums:
      case PickerSourceKind.images:
      case PickerSourceKind.videos:
      case PickerSourceKind.media:
        final media = switch (source) {
          PickerSourceKind.images => PickerMediaKind.image,
          PickerSourceKind.videos => PickerMediaKind.video,
          _ => PickerMediaKind.common,
        };
        if (isAndroid()) {
          await _pickFiles(presentation, media: media);
        } else {
          final result = await presentation.promptMedia(media);
          if (result != null && presentation.active) {
            await commitFiles(result, replace: false);
          }
        }
      case PickerSourceKind.text:
        final message = await presentation.promptText();
        if (message != null) commitText(message, replace: replaceDesktop(), fromClipboard: false);
      case PickerSourceKind.clipboard:
        await _pickClipboard(presentation);
      case PickerSourceKind.app:
        await presentation.promptApk();
    }
  }

  /// Activity recreation may deliver a previous camera result without a UI.
  Future<bool> restoreCameraSelection() async {
    try {
      final photos = await host.recoverCameraPhotos();
      if (photos == null || photos.isEmpty) return false;
      await commitFiles(photos, replace: false);
      return true;
    } catch (e) {
      _logger.warning('Could not restore camera result', e);
      return false;
    }
  }

  Future<void> addApplications(List<ApkSource> apps) => commitFiles(host.captureApplications(apps), replace: false);

  Future<void> _takePhoto(PickerPresentation presentation) async {
    try {
      final photo = await host.capturePhoto();
      if (photo != null) await commitFiles([photo], replace: false);
    } catch (e) {
      _logger.warning('Failed to capture photo', e);
      if (presentation.active) await presentation.feedback(PickerFeedback.cameraFailed);
    }
  }

  Future<void> _pickFiles(PickerPresentation presentation, {String mimeType = '*/*', PickerMediaKind? media}) async {
    final loading = presentation.captureLoading();
    try {
      if (isAndroid()) {
        final uris = await host.pickAndroidDocuments(mimeType: mimeType, media: media);
        if (uris == null || uris.isEmpty || !presentation.active) return;
        final files = await loading.during(host.readAndroidDocuments(uris));
        if (!presentation.active) return;
        if (files.isNotEmpty) await commitFiles(files, replace: false);
        if (presentation.active && files.length < uris.length) await presentation.feedback(PickerFeedback.unreadableSelection);
      } else {
        final result = await host.pickPlatformFiles(mimeType: mimeType);
        await loading.during(commitFiles(result, replace: replaceDesktop()));
      }
    } catch (e) {
      final issue = host.classifyFailure(e);
      if (issue == PickerFailure.cancelled || issue == PickerFailure.busy) return;
      _logger.warning('Failed to pick files', e);
      if (!presentation.active) return;
      await presentation.feedback(
        isAndroid()
            ? issue == PickerFailure.pickerFailed
                  ? PickerFeedback.pickerFailed
                  : PickerFeedback.unreadableSelection
            : PickerFeedback.permission,
      );
    }
  }

  Future<void> _pickFolder(PickerPresentation presentation) async {
    final android = isAndroid();
    final useTree = android && (derivedAndroidSdk() ?? 0) >= host.androidTreeMinSdk;
    if (android && !useTree) {
      try {
        await host.requestLegacyStorage();
      } catch (e) {
        _logger.warning('Failed to request storage permission', e);
      }
    }
    if (!presentation.active) return;

    final loading = presentation.captureLoading();
    try {
      if (useTree) {
        final tree = await host.pickAndroidTree();
        if (tree == null || !presentation.active) return;
        final empty = await loading.during(() async {
          final files = await host.readAndroidTree(tree);
          if (files.isEmpty || !presentation.active) return true;
          await commitFiles(files, replace: false);
          return false;
        }());
        if (empty && presentation.active) await presentation.feedback(PickerFeedback.emptyFolder);
      } else {
        final path = await host.pickDirectory(androidSdkInt: isAndroid() ? rawAndroidSdk() : null);
        if (path != null) await loading.during(commitDirectory(path, replace: replaceDesktop()));
      }
    } catch (e) {
      if (host.classifyFailure(e) == PickerFailure.cancelled) {
        _logger.info('User canceled file picker');
        return;
      }
      _logger.warning('Failed to pick directory', e);
      if (presentation.active) await presentation.feedback(PickerFeedback.permission);
    }
  }

  Future<void> _pickClipboard(PickerPresentation presentation) async {
    final PickedClipboard selection;
    try {
      selection = await host.readClipboard();
    } catch (e) {
      _logger.warning('Could not read the clipboard', e);
      if (presentation.active) await presentation.feedback(PickerFeedback.clipboardUnavailable);
      return;
    }
    switch (selection) {
      case PickedClipboardText(:final text):
        commitText(text, replace: replaceDesktop(), fromClipboard: true);
      case PickedClipboardImage(:final bytes, :final name):
        commitClipboardImage(bytes, name, replace: replaceDesktop());
      case PickedClipboardFiles(:final files):
        await commitFiles(files, replace: replaceDesktop());
      case PickedClipboardEmpty():
        if (presentation.active) await presentation.feedback(PickerFeedback.emptyClipboard);
    }
  }
}
