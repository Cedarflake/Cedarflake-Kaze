// Modified by Cedarflake for Kaze: source prompts and presentation only.

import 'package:flutter/foundation.dart';
import 'package:localsend_app/feature/selection/selection_picker_workflow.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_app/pages/apk_picker_page.dart';
import 'package:localsend_app/provider/selection/picker_workflow_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart' show KazePlatform;
import 'package:localsend_app/util/native/selection_picker_host.dart';
import 'package:localsend_app/util/ui/asset_picker_translated_text_delegate.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/error_dialog.dart';
import 'package:localsend_app/widget/dialogs/loading_dialog.dart';
import 'package:localsend_app/widget/dialogs/message_input_dialog.dart';
import 'package:localsend_app/widget/dialogs/no_permission_dialog.dart';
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

class PickFileAction extends AsyncGlobalAction {
  final FilePickerOption option;
  final BuildContext context;

  PickFileAction({required this.option, required this.context});

  @override
  Future<void> reduce() => ref
      .read(selectionPickerWorkflowProvider)
      .pick(
        PickerSourceKind.values.byName(option.name),
        _PickerPresentation(context),
      );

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
  const _PickerPresentation(this.context);
  final BuildContext context;

  @override
  bool get active => context.mounted;

  @override
  PickerLoading captureLoading() => _PickerLoading(Navigator.of(context));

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
  Future<String?> promptText() =>
      showDialog<String>(context: context, animationStyle: KazeMotion.modal(context), builder: (_) => const MessageInputDialog());

  @override
  Future<void> promptApk() async {
    await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ApkPickerPage()));
  }

  @override
  Future<void> feedback(PickerFeedback feedback) async {
    if (!context.mounted) return;
    switch (feedback) {
      case PickerFeedback.cameraFailed:
        context.showSnackBar(t.sendTab.cameraFailed);
      case PickerFeedback.emptyClipboard:
        context.showSnackBar(t.general.noItemInClipboard);
      case PickerFeedback.clipboardUnavailable:
        context.showSnackBar(t.failures.copy);
      case PickerFeedback.pickerFailed:
      case PickerFeedback.unreadableSelection:
        // The source sheet covers the home scaffold's snack bars.
        await showDialog<void>(
          context: context,
          animationStyle: KazeMotion.modal(context),
          builder: (_) => ErrorDialog(message: feedback == PickerFeedback.pickerFailed ? t.sendTab.pickerFailed : t.sendTab.unreadableSelection),
        );
      case PickerFeedback.permission:
        await showDialog(context: context, animationStyle: KazeMotion.modal(context), builder: (_) => const NoPermissionDialog());
      case PickerFeedback.emptyFolder:
        await showDialog<void>(
          context: context,
          animationStyle: KazeMotion.modal(context),
          builder: (dialog) => AlertDialog(
            content: Text(t.sendTab.mobile.emptyFolder),
            actions: [TextButton(onPressed: () => Navigator.of(dialog).pop(), child: Text(t.general.close))],
          ),
        );
    }
  }
}
