import 'package:localsend_app/feature/selection/application/selection_import.dart';
import 'package:localsend_app/model/apk_source.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:logging/logging.dart';

final _logger = Logger('FilePickerHelper');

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
  Future<List<CrossFile>?> promptApk();
}

class SelectionPickerWorkflow {
  const SelectionPickerWorkflow({
    required this.host,
    required this.isAndroid,
    required this.replaceDesktop,
    required this.derivedAndroidSdk,
    required this.rawAndroidSdk,
    required this.beginImport,
  });

  final SelectionPickerHost host;
  final bool Function() isAndroid;
  // Phones combine sources; desktops replace after a successful pick.
  final bool Function() replaceDesktop;
  final int? Function() derivedAndroidSdk;
  final int? Function() rawAndroidSdk;
  final PickerDraft Function({required bool replace, bool Function()? whileActive}) beginImport;

  Future<List<CrossFile>?> pick(PickerSourceKind source, PickerPresentation presentation) async {
    final draft = beginImport(
      whileActive: source == PickerSourceKind.camera ? null : () => presentation.active,
      replace: switch (source) {
        PickerSourceKind.file ||
        PickerSourceKind.otherFiles ||
        PickerSourceKind.audio ||
        PickerSourceKind.folder ||
        PickerSourceKind.text ||
        PickerSourceKind.clipboard => replaceDesktop(),
        _ => false,
      },
    );
    switch (source) {
      case PickerSourceKind.camera:
        await _takePhoto(draft, presentation);
      case PickerSourceKind.audio:
        await _pickFiles(draft, presentation, mimeType: 'audio/*');
      case PickerSourceKind.otherFiles:
      case PickerSourceKind.file:
        await _pickFiles(draft, presentation);
      case PickerSourceKind.folder:
        await _pickFolder(draft, presentation);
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
          await _pickFiles(draft, presentation, media: media);
        } else {
          final result = await _attempt(presentation, PickerFeedback.mediaFailed, () => presentation.promptMedia(media));
          if (result != null && presentation.active) {
            await _commitSelection(draft, presentation, result);
          }
        }
      case PickerSourceKind.text:
        final message = await presentation.promptText();
        if (message != null && presentation.active) draft.text(message, fromClipboard: false);
      case PickerSourceKind.clipboard:
        await _pickClipboard(draft, presentation);
      case PickerSourceKind.app:
        return presentation.promptApk();
    }
    return draft.committed;
  }

  /// Activity recreation may deliver a previous camera result without a UI.
  Future<bool> restoreCameraSelection({bool Function()? whileActive}) async {
    try {
      final draft = beginImport(replace: false, whileActive: whileActive);
      final photos = await host.recoverCameraPhotos();
      if (photos == null || photos.isEmpty) return false;
      return await draft.files(photos);
    } catch (e) {
      _logger.warning('Could not restore camera result', e);
      return false;
    }
  }

  Future<List<CrossFile>?> addApplications(List<ApkSource> apps, {bool Function()? whileActive}) async {
    final draft = beginImport(replace: false, whileActive: whileActive);
    await draft.files(host.captureApplications(apps));
    return draft.committed;
  }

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
  Future<void> _commitSelection(PickerDraft draft, PickerPresentation presentation, List<PickedFile> files) async {
    await _attempt(presentation, PickerFeedback.readFailed, () => draft.files(files));
  }

  Future<void> _takePhoto(PickerDraft draft, PickerPresentation presentation) async {
    final photo = await _attempt(presentation, PickerFeedback.cameraFailed, host.capturePhoto);
    if (photo != null) await _commitSelection(draft, presentation, [photo]);
  }

  Future<void> _pickFiles(PickerDraft draft, PickerPresentation presentation, {String mimeType = '*/*', PickerMediaKind? media}) async {
    final loading = presentation.captureLoading();
    if (isAndroid()) {
      final uris = await _attempt(presentation, PickerFeedback.pickerFailed, () => host.pickAndroidDocuments(mimeType: mimeType, media: media));
      if (uris == null || uris.isEmpty || !presentation.active) return;
      await _attempt(presentation, PickerFeedback.readFailed, () async {
        final files = await loading.during(host.readAndroidDocuments(uris));
        if (!presentation.active) return;
        if (files.isNotEmpty) await draft.files(files);
        if (presentation.active && files.length < uris.length) {
          await presentation.feedback(files.isEmpty ? PickerFeedback.readFailed : PickerFeedback.unreadableSelection);
        }
      });
    } else {
      final files = await _attempt(presentation, PickerFeedback.pickerFailed, () => host.pickPlatformFiles(mimeType: mimeType));
      if (files == null || !presentation.active) return;
      await _attempt(presentation, PickerFeedback.readFailed, () => loading.during(draft.files(files)));
    }
  }

  Future<void> _pickFolder(PickerDraft draft, PickerPresentation presentation) async {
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
        if (files.isNotEmpty && presentation.active) await draft.files(files);
        return files.isEmpty;
      }

      final empty = await _attempt(presentation, PickerFeedback.readFailed, () => loading.during(readTree()));
      if (empty == true && draft.isCurrent && presentation.active) await presentation.feedback(PickerFeedback.emptyFolder);
    } else {
      final path = await _attempt(
        presentation,
        PickerFeedback.pickerFailed,
        () => host.pickDirectory(androidSdkInt: android ? rawAndroidSdk() : null),
      );
      if (path == null || !presentation.active) return;
      final added = await _attempt(presentation, PickerFeedback.readFailed, () => loading.during(draft.directory(path)));
      if (added == false && draft.isCurrent && presentation.active) await presentation.feedback(PickerFeedback.emptyFolder);
    }
  }

  Future<void> _pickClipboard(PickerDraft draft, PickerPresentation presentation) async {
    final selection = await _attempt(presentation, PickerFeedback.clipboardUnavailable, host.readClipboard);
    if (selection == null || !draft.isCurrent || !presentation.active) return;
    switch (selection) {
      case PickedClipboardText(:final text):
        draft.text(text, fromClipboard: true);
      case PickedClipboardImage(:final bytes, :final name):
        draft.clipboardImage(bytes, name);
      case PickedClipboardFiles(:final files):
        await _commitSelection(draft, presentation, files);
      case PickedClipboardEmpty():
        if (presentation.active) await presentation.feedback(PickerFeedback.emptyClipboard);
    }
  }
}
