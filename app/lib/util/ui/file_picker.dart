// Modified by Cedarflake for Kaze: source prompts and presentation only.

import 'package:flutter/foundation.dart';
import 'package:localsend_app/feature/selection/application/selection_picker_workflow.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_app/pages/apk_picker_page.dart';
import 'package:localsend_app/provider/selection/picker_workflow_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart' show KazePlatform;
import 'package:localsend_app/util/native/selection_picker_host.dart';
import 'package:localsend_app/util/ui/asset_picker_translated_text_delegate.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/dialogs/loading_dialog.dart';
import 'package:localsend_app/widget/dialogs/message_input_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/picker_feedback.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

enum FilePickerOption {
  camera(Symbols.photo_camera_rounded),
  albums(Symbols.photo_library_rounded),
  images(Symbols.image_rounded),
  audio(Symbols.music_note_rounded),
  videos(Symbols.movie_rounded),
  otherFiles(Symbols.folder_open_rounded),
  file(Symbols.description_rounded),
  folder(Symbols.folder_rounded),
  media(Symbols.image_rounded),
  text(Symbols.subject_rounded),
  app(Symbols.apps_rounded),
  clipboard(Symbols.content_paste_rounded);

  const FilePickerOption(this.icon);

  final IconData icon;

  String get label {
    switch (this) {
      case FilePickerOption.camera:
        return t.sendTab.picker.camera;
      case FilePickerOption.albums:
        return t.sendTab.picker.albums;
      case FilePickerOption.images:
        return t.sendTab.picker.images;
      case FilePickerOption.audio:
        return t.sendTab.picker.audio;
      case FilePickerOption.videos:
        return t.sendTab.picker.videos;
      case FilePickerOption.otherFiles:
        return t.sendTab.picker.otherFiles;
      case FilePickerOption.file:
        return t.sendTab.picker.file;
      case FilePickerOption.folder:
        return t.sendTab.picker.folder;
      case FilePickerOption.media:
        return t.sendTab.picker.media;
      case FilePickerOption.text:
        return t.sendTab.picker.text;
      case FilePickerOption.app:
        return t.sendTab.picker.app;
      case FilePickerOption.clipboard:
        return t.sendTab.picker.clipboard;
    }
  }

  static List<FilePickerOption> mediaSources(TargetPlatform platform) => [
    camera,
    albums,
    images,
    videos,
    audio,
    if (platform == TargetPlatform.android) app,
  ];

  static List<FilePickerOption> getOptionsForPlatform() {
    if (defaultTargetPlatform.isKazeMobile) {
      return [...mediaSources(defaultTargetPlatform), otherFiles, text, clipboard, folder];
    }
    return const [file, folder, text, clipboard];
  }
}

class PickFileAction extends AsyncGlobalActionWithResult<List<CrossFile>?> {
  final FilePickerOption option;
  final BuildContext context;
  final bool Function()? whileActive;

  PickFileAction({required this.option, required this.context, this.whileActive});

  @override
  Future<List<CrossFile>?> reduce() {
    if (!context.mounted) return Future.value();
    final area = PickerFeedbackArea.maybeOf(context);
    area?.show(null);
    // A dismissed picker stays mounted until its exit animation completes.
    // Standalone pages can be covered by their own loading route.
    final route = area == null ? null : ModalRoute.of(context);
    bool active() => (whileActive?.call() ?? true) && (route == null || route.isCurrent && TransferSteps.isCurrent(context));
    return ref
        .read(selectionPickerWorkflowProvider)
        .pick(
          PickerSourceKind.values.byName(option.name),
          _PickerPresentation(context, active),
        );
  }

  @override
  String toString() => 'PickAction(option: $option)';
}

class _PickerLoading implements PickerLoading {
  const _PickerLoading(this.navigator);
  final NavigatorState navigator;
  @override
  Future<T> during<T>(Future<T> work) => LoadingDialog.during(navigator, work);
}

class _PickerPresentation implements PickerPresentation {
  const _PickerPresentation(this.context, this.whileActive);
  final BuildContext context;
  final bool Function() whileActive;

  @override
  bool get active => context.mounted && whileActive();

  @override
  PickerLoading captureLoading() => PickerFeedbackArea.maybeOf(context) ?? _PickerLoading(Navigator.of(context));

  @override
  Future<List<PickedFile>?> promptMedia(PickerMediaKind kind) async {
    final result = await AssetPicker.pickAssets(
      context,
      pickerConfig: AssetPickerConfig(
        requestType: switch (kind) {
          PickerMediaKind.common => RequestType.common,
          PickerMediaKind.image => RequestType.image,
          PickerMediaKind.video => RequestType.video,
        },
        maxAssets: 999,
        textDelegate: const TranslatedAssetPickerTextDelegate(),
      ),
    );
    return result == null ? null : pickedAssetFiles(result);
  }

  @override
  Future<String?> promptText() => openTransferPanel<String>(context, const MessageInputDialog());

  @override
  Future<List<CrossFile>?> promptApk() => Navigator.of(context).push(MaterialPageRoute<List<CrossFile>>(builder: (_) => const ApkPickerPage()));

  @override
  Future<void> feedback(PickerFeedback feedback) async {
    if (!active) return;
    final area = PickerFeedbackArea.maybeOf(context);
    if (area != null) {
      area.show(feedback);
    } else {
      context.showSnackBar(feedback.message);
    }
  }
}
