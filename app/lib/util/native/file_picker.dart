// Modified by Cedarflake for Kaze: launch Android media pickers with per-item access.

import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart' show ImagePicker, ImageSource;
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/pages/apk_picker_page.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/determine_image_type.dart';
import 'package:localsend_app/util/image_converter.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' as android_channel;
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:localsend_app/util/native/pick_directory_path.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/asset_picker_translated_text_delegate.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/error_dialog.dart';
import 'package:localsend_app/widget/dialogs/loading_dialog.dart';
import 'package:localsend_app/widget/dialogs/message_input_dialog.dart';
import 'package:localsend_app/widget/dialogs/no_permission_dialog.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/util/file_path_helper.dart';
import 'package:logging/logging.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pasteboard/pasteboard.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:uri_content/uri_content.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

final _logger = Logger('FilePickerHelper');
final _uriContent = UriContent();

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

// Phones combine sources, desktops replace a batch only after a successful pick.
bool get _replaceSelection => checkPlatformIsDesktop();

class PickFileAction extends AsyncGlobalAction {
  final FilePickerOption option;
  final BuildContext context;

  PickFileAction({
    required this.option,
    required this.context,
  });

  @override
  Future<void> reduce() async {
    switch (option) {
      case FilePickerOption.camera:
        await _takePhoto(context, ref);
        break;
      case FilePickerOption.audio:
        await _pickFiles(context, ref, mimeType: 'audio/*');
        break;
      case FilePickerOption.otherFiles:
      case FilePickerOption.file:
        await _pickFiles(context, ref);
        break;
      case FilePickerOption.folder:
        // ignore: use_build_context_synchronously
        await _pickFolder(context, ref);
        break;
      case FilePickerOption.albums:
      case FilePickerOption.images:
      case FilePickerOption.videos:
      case FilePickerOption.media:
        if (defaultTargetPlatform == TargetPlatform.android) {
          final source = switch (option) {
            FilePickerOption.images => android_channel.VisualMedia.images,
            FilePickerOption.videos => android_channel.VisualMedia.videos,
            _ => android_channel.VisualMedia.albums,
          };
          await _pickFiles(context, ref, visualMedia: source);
          break;
        }
        final requestType = switch (option) {
          FilePickerOption.images => RequestType.image,
          FilePickerOption.videos => RequestType.video,
          _ => RequestType.common,
        };
        await _pickMedia(context, ref, requestType);
        break;
      case FilePickerOption.text:
        // ignore: use_build_context_synchronously
        await _pickText(context, ref);
        break;
      case FilePickerOption.clipboard:
        // ignore: use_build_context_synchronously
        await _pickClipboard(context, ref);
        break;
      case FilePickerOption.app:
        // ignore: use_build_context_synchronously
        await _pickApp(context);
        break;
    }
  }

  @override
  String toString() {
    return 'PickAction(option: $option)';
  }
}

Future<void> _takePhoto(BuildContext context, Ref ref) async {
  try {
    final photo = await ImagePicker().pickImage(source: ImageSource.camera);
    if (photo != null) {
      await ref.redux(selectedSendingFilesProvider).dispatchAsync(AddFilesAction(files: [photo], converter: CrossFileConverters.convertXFile));
    }
  } catch (e) {
    _logger.warning('Failed to capture photo', e);
    if (context.mounted) context.showSnackBar(t.sendTab.cameraFailed);
  }
}

/// Android can reclaim the activity while the camera is in the foreground.
Future<bool> restoreCameraSelection(Ref ref) async {
  try {
    final result = await ImagePicker().retrieveLostData();
    final photos = result.files;
    if (photos == null || photos.isEmpty) return false;
    await ref.redux(selectedSendingFilesProvider).dispatchAsync(AddFilesAction(files: photos, converter: CrossFileConverters.convertXFile));
    return true;
  } catch (e) {
    _logger.warning('Could not restore camera result', e);
    return false;
  }
}

Future<void> _pickFiles(BuildContext context, Ref ref, {String mimeType = '*/*', android_channel.VisualMedia? visualMedia}) async {
  final navigator = Navigator.of(context);
  try {
    if (defaultTargetPlatform == TargetPlatform.android) {
      final uris = visualMedia == null
          ? await android_channel.pickFilesAndroid(mimeType: mimeType)
          : await android_channel.pickVisualMediaAndroid(visualMedia);
      if (uris == null || uris.isEmpty || !context.mounted) return;
      final files = await LoadingDialog.during(navigator, android_channel.readFilesAndroid(uris));
      if (!context.mounted) return;
      if (files.isNotEmpty) {
        await ref.redux(selectedSendingFilesProvider).dispatchAsync(AddFilesAction(files: files, converter: CrossFileConverters.convertFileInfo));
      }
      if (context.mounted && files.length < uris.length) await _showPickerError(context, t.sendTab.unreadableSelection);
    } else {
      final result = await openFiles(
        acceptedTypeGroups: mimeType == 'audio/*' && defaultTargetPlatform == TargetPlatform.iOS
            ? const [
                XTypeGroup(uniformTypeIdentifiers: ['public.audio']),
              ]
            : const [],
      );
      await LoadingDialog.during(
        navigator,
        ref
            .redux(selectedSendingFilesProvider)
            .dispatchAsync(
              AddFilesAction(
                files: result,
                replace: _replaceSelection,
                converter: CrossFileConverters.convertXFile,
              ),
            ),
      );
    }
  } catch (e) {
    if (e is PlatformException && (e.code == 'CANCELED' || e.code == 'BUSY')) return;
    _logger.warning('Failed to pick files', e);
    if (!context.mounted) return;
    if (defaultTargetPlatform == TargetPlatform.android) {
      await _showPickerError(context, e is PlatformException && e.code == 'PICKER_FAILED' ? t.sendTab.pickerFailed : t.sendTab.unreadableSelection);
    } else {
      await showDialog(context: context, animationStyle: KazeMotion.modal(context), builder: (_) => const NoPermissionDialog());
    }
  }
}

// The source sheet covers the home scaffold's snack bars.
Future<void> _showPickerError(BuildContext context, String message) => showDialog<void>(
  context: context,
  animationStyle: KazeMotion.modal(context),
  builder: (_) => ErrorDialog(error: message),
);

Future<void> _pickFolder(BuildContext context, Ref ref) async {
  final android = defaultTargetPlatform == TargetPlatform.android;
  final useTree = android && (ref.read(deviceInfoProvider).androidSdkInt ?? 0) >= android_channel.contentUriMinSdk;
  if (android && !useTree) {
    try {
      await Permission.storage.request();
    } catch (e) {
      _logger.warning('Failed to request storage permission', e);
    }
  }

  if (!context.mounted) {
    return;
  }

  final navigator = Navigator.of(context);
  try {
    if (useTree) {
      // Android 8 and above have more predictable content URIs that we can parse.
      final tree = await android_channel.pickDirectoryAndroid();
      if (tree == null || !context.mounted) return;
      final empty = await LoadingDialog.during(navigator, () async {
        final files = await android_channel.readDirectoryAndroid(tree);
        if (files.isEmpty || !context.mounted) return true;
        await ref.redux(selectedSendingFilesProvider).dispatchAsync(AddFilesAction(files: files, converter: CrossFileConverters.convertFileInfo));
        return false;
      }());
      if (empty && context.mounted) {
        await showDialog<void>(
          context: context,
          animationStyle: KazeMotion.modal(context),
          builder: (dialog) => AlertDialog(
            content: Text(t.sendTab.mobile.emptyFolder),
            actions: [TextButton(onPressed: () => Navigator.of(dialog).pop(), child: Text(t.general.close))],
          ),
        );
      }
    } else {
      final directoryPath = await pickDirectoryPath();
      if (directoryPath != null) {
        await LoadingDialog.during(
          navigator,
          ref.redux(selectedSendingFilesProvider).dispatchAsync(AddDirectoryAction(directoryPath, replace: _replaceSelection)),
        );
      }
    }
  } catch (e) {
    if (e is PlatformException && e.code == 'CANCELED') {
      // User canceled the file picker
      _logger.info('User canceled file picker');
      return;
    }

    _logger.warning('Failed to pick directory', e);
    if (context.mounted) await showDialog(context: context, animationStyle: KazeMotion.modal(context), builder: (_) => const NoPermissionDialog());
  }
}

Future<void> _pickMedia(BuildContext context, Ref ref, RequestType requestType) async {
  final List<AssetEntity>? result = await AssetPicker.pickAssets(
    context,
    pickerConfig: AssetPickerConfig(requestType: requestType, maxAssets: 999, textDelegate: const TranslatedAssetPickerTextDelegate()),
  );

  if (result != null && context.mounted) {
    await ref
        .redux(selectedSendingFilesProvider)
        .dispatchAsync(
          AddFilesAction(
            files: result,
            converter: CrossFileConverters.convertAssetEntity,
          ),
        );
  }
}

Future<void> _pickText(BuildContext context, Ref ref) async {
  final result = await showDialog<String>(context: context, animationStyle: KazeMotion.modal(context), builder: (_) => const MessageInputDialog());
  if (result != null) {
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: result, replace: _replaceSelection));
  }
}

Future<void> _pickClipboard(BuildContext context, Ref ref) async {
  final data = await Clipboard.getData(Clipboard.kTextPlain);
  if (data?.text != null) {
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: data!.text!, replace: _replaceSelection));
    return;
  }

  final image = await Pasteboard.image;
  if (image != null) {
    // Adding temporary variable because Dart analyzer somehow doesn't properly downcast Uint8List? to Uint8List
    Uint8List currImage = image;
    String imageType = determineImageType(image);

    // On Windows, Pasteboard read image from clipboard as BMP which is large and inefficient. Attempt to convert to PNG
    if (imageType == 'bmp') {
      try {
        final pngImage = await convertBmpToPng(image);
        currImage = pngImage;
        imageType = 'png';
      } catch (e) {
        // Fail to convert to png, proceed with existing bmp
      }
    }

    final now = DateTime.now();
    final fileName =
        'clipboard_${now.year}-${now.month.twoDigitString}-${now.day.twoDigitString}_${now.hour.twoDigitString}-${now.minute.twoDigitString}.$imageType';
    ref
        .redux(selectedSendingFilesProvider)
        .dispatch(
          AddBinaryAction(
            replace: _replaceSelection,
            bytes: currImage,
            fileType: FileType.image,
            fileName: fileName,
          ),
        );
    return;
  }

  final List<String> files = await Pasteboard.files();
  if (files.isNotEmpty) {
    await ref
        .redux(selectedSendingFilesProvider)
        .dispatchAsync(
          AddFilesAction(
            replace: _replaceSelection,
            files: files.map((e) => XFile(e)).toList(),
            converter: (file) async {
              if (!file.path.startsWith('content://')) {
                return CrossFileConverters.convertXFile(file);
              }
              // handle content uri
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
            },
          ),
        );
    return;
  }

  if (!context.mounted) {
    return;
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(t.general.noItemInClipboard),
    ),
  );
}

Future<void> _pickApp(BuildContext context) async {
  await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ApkPickerPage()));
}

extension on int {
  String get twoDigitString => toString().padLeft(2, '0');
}
