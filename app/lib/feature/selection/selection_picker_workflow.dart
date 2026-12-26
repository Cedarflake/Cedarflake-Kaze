import 'dart:typed_data';

import 'package:localsend_app/model/apk_source.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:logging/logging.dart';

final _logger = Logger('FilePickerHelper');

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
          final result = await _attempt(presentation, PickerFeedback.mediaFailed, () => presentation.promptMedia(media));
          if (result != null && presentation.active) {
            await _commitSelection(presentation, result, replace: false);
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

  Future<T?> _attempt<T>(PickerPresentation presentation, PickerFeedback fallback, Future<T> Function() work) async {
    try {
      return await work();
    } catch (e, st) {
      final feedback = switch (host.classifyFailure(e)) {
        PickerFailure.cancelled || PickerFailure.busy => null,
        PickerFailure.pickerFailed => PickerFeedback.pickerFailed,
        PickerFailure.permission => PickerFeedback.permission,
        PickerFailure.storageFull => PickerFeedback.storageFull,
        PickerFailure.readFailed => PickerFeedback.readFailed,
        PickerFailure.other => fallback,
      };
      if (feedback != null) {
        _logger.warning('Could not complete selection (${feedback.name})', e, st);
        if (presentation.active) await presentation.feedback(feedback);
      }
      return null;
    }
  }

  // Native picks are lazy. Reading a source can fail after the dialog closed.
  Future<void> _commitSelection(PickerPresentation presentation, List<PickedFile> files, {required bool replace}) async {
    await _attempt(presentation, PickerFeedback.readFailed, () => commitFiles(files, replace: replace));
  }

  Future<void> _takePhoto(PickerPresentation presentation) async {
    final photo = await _attempt(presentation, PickerFeedback.cameraFailed, host.capturePhoto);
    if (photo != null) await _commitSelection(presentation, [photo], replace: false);
  }

  Future<void> _pickFiles(PickerPresentation presentation, {String mimeType = '*/*', PickerMediaKind? media}) async {
    final loading = presentation.captureLoading();
    if (isAndroid()) {
      final uris = await _attempt(presentation, PickerFeedback.pickerFailed, () => host.pickAndroidDocuments(mimeType: mimeType, media: media));
      if (uris == null || uris.isEmpty || !presentation.active) return;
      await _attempt(presentation, PickerFeedback.readFailed, () async {
        final files = await loading.during(host.readAndroidDocuments(uris));
        if (!presentation.active) return;
        if (files.isNotEmpty) await commitFiles(files, replace: false);
        if (presentation.active && files.length < uris.length) {
          await presentation.feedback(files.isEmpty ? PickerFeedback.readFailed : PickerFeedback.unreadableSelection);
        }
      });
    } else {
      final files = await _attempt(presentation, PickerFeedback.pickerFailed, () => host.pickPlatformFiles(mimeType: mimeType));
      if (files == null || !presentation.active) return;
      await _attempt(presentation, PickerFeedback.readFailed, () => loading.during(commitFiles(files, replace: replaceDesktop())));
    }
  }

  Future<void> _pickFolder(PickerPresentation presentation) async {
    final android = isAndroid();
    final useTree = android && (derivedAndroidSdk() ?? 0) >= host.androidTreeMinSdk;
    if (android && !useTree) {
      bool? granted;
      try {
        granted = await host.requestLegacyStorage();
      } catch (e) {
        _logger.warning('Failed to request storage permission', e);
      }
      if (granted == false) {
        if (presentation.active) await presentation.feedback(PickerFeedback.permission);
        return;
      }
    }
    if (!presentation.active) return;

    final loading = presentation.captureLoading();
    if (useTree) {
      final tree = await _attempt(presentation, PickerFeedback.pickerFailed, host.pickAndroidTree);
      if (tree == null || !presentation.active) return;
      Future<bool> readTree() async {
        final files = await host.readAndroidTree(tree);
        if (files.isNotEmpty && presentation.active) await commitFiles(files, replace: false);
        return files.isEmpty;
      }

      final empty = await _attempt(presentation, PickerFeedback.readFailed, () => loading.during(readTree()));
      if (empty == true && presentation.active) await presentation.feedback(PickerFeedback.emptyFolder);
    } else {
      final path = await _attempt(
        presentation,
        PickerFeedback.pickerFailed,
        () => host.pickDirectory(androidSdkInt: android ? rawAndroidSdk() : null),
      );
      if (path == null || !presentation.active) return;
      await _attempt(presentation, PickerFeedback.readFailed, () => loading.during(commitDirectory(path, replace: replaceDesktop())));
    }
  }

  Future<void> _pickClipboard(PickerPresentation presentation) async {
    final selection = await _attempt(presentation, PickerFeedback.clipboardUnavailable, host.readClipboard);
    if (selection == null) return;
    switch (selection) {
      case PickedClipboardText(:final text):
        commitText(text, replace: replaceDesktop(), fromClipboard: true);
      case PickedClipboardImage(:final bytes, :final name):
        commitClipboardImage(bytes, name, replace: replaceDesktop());
      case PickedClipboardFiles(:final files):
        await _commitSelection(presentation, files, replace: replaceDesktop());
      case PickedClipboardEmpty():
        if (presentation.active) await presentation.feedback(PickerFeedback.emptyClipboard);
    }
  }
}
