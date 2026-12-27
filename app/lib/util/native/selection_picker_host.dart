import 'package:localsend_app/model/apk_source.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:localsend_app/util/native/file_picker.dart' as native;
import 'package:localsend_app/util/native/pick_directory_path.dart';
import 'package:localsend_app/util/native/storage_permission.dart';
import 'package:permission_handler/permission_handler.dart' show PermissionStatus;
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

class NativeSelectionPickerHost implements SelectionPickerHost {
  const NativeSelectionPickerHost();

  @override
  int get androidTreeMinSdk => native.contentUriMinSdk;

  @override
  Future<PickedFile?> capturePhoto() async {
    final photo = await native.captureCameraPhoto();
    return photo == null ? null : () => CrossFileConverters.convertXFile(photo);
  }

  @override
  Future<List<PickedFile>?> recoverCameraPhotos() async {
    final photos = await native.readLostCameraPhotos();
    return photos
        ?.map<PickedFile>(
          (photo) =>
              () => CrossFileConverters.convertXFile(photo),
        )
        .toList();
  }

  @override
  List<PickedFile> captureApplications(List<ApkSource> apps) => apps
      .map<PickedFile>(
        (app) =>
            () => CrossFileConverters.convertApplication(app),
      )
      .toList();

  @override
  Future<List<String>?> pickAndroidDocuments({required String mimeType, PickerMediaKind? media}) => native.pickAndroidDocumentUris(
    mimeType: mimeType,
    visualMedia: switch (media) {
      PickerMediaKind.common => native.VisualMedia.albums,
      PickerMediaKind.image => native.VisualMedia.images,
      PickerMediaKind.video => native.VisualMedia.videos,
      null => null,
    },
  );

  @override
  Future<List<PickedFile>> readAndroidDocuments(List<String> uris) async => (await native.readFilesAndroid(uris))
      .map<PickedFile>(
        (file) =>
            () => CrossFileConverters.convertFileInfo(file),
      )
      .toList();

  @override
  Future<List<PickedFile>> pickPlatformFiles({required String mimeType}) async =>
      (await native.pickPlatformFiles(mimeType: mimeType))
          .map<PickedFile>(
            (file) =>
                () => CrossFileConverters.convertXFile(file),
          )
          .toList();

  @override
  Future<bool> requestLegacyStorage() async {
    final status = await requestLegacyStoragePermission();
    return status == PermissionStatus.granted || status == PermissionStatus.limited;
  }

  @override
  Future<String?> pickAndroidTree() => native.pickDirectoryAndroid();

  @override
  Future<List<PickedFile>> readAndroidTree(String tree) async => (await native.readDirectoryAndroid(tree))
      .map<PickedFile>(
        (file) =>
            () => CrossFileConverters.convertFileInfo(file),
      )
      .toList();

  @override
  Future<String?> pickDirectory({required int? androidSdkInt}) => pickDirectoryPath(androidSdkInt: androidSdkInt);

  @override
  PickerFailure classifyFailure(Object error) {
    // wechat_assets_picker exposes a denied photo library request as a StateError.
    if (error is StateError &&
        (error.message == 'Permission state error with ${PermissionState.denied}.' ||
            error.message == 'Permission state error with ${PermissionState.restricted}.')) {
      return PickerFailure.permission;
    }
    return switch (native.classifyPickerFailure(error)) {
      native.NativePickerFailure.cancelled => PickerFailure.cancelled,
      native.NativePickerFailure.busy => PickerFailure.busy,
      native.NativePickerFailure.pickerFailed => PickerFailure.pickerFailed,
      native.NativePickerFailure.permission => PickerFailure.permission,
      native.NativePickerFailure.storageFull => PickerFailure.storageFull,
      native.NativePickerFailure.readFailed => PickerFailure.readFailed,
      native.NativePickerFailure.other => PickerFailure.other,
    };
  }

  @override
  Future<PickedClipboard> readClipboard() async => switch (await native.readClipboardSelection()) {
    native.ClipboardTextSelection(:final text) => PickedClipboardText(text),
    native.ClipboardImageSelection(:final bytes, :final fileName) => PickedClipboardImage(bytes, fileName),
    native.ClipboardFileSelection(:final files) => PickedClipboardFiles(
      files
          .map<PickedFile>(
            (file) =>
                () => native.convertClipboardFile(file),
          )
          .toList(),
    ),
    native.EmptyClipboardSelection() => const PickedClipboardEmpty(),
  };
}

/// The media picker is a visual prompt; its chosen asset conversion/metadata
/// stays here rather than in the widget or selection workflow.
List<PickedFile> pickedAssetFiles(List<AssetEntity> assets) => assets
    .map<PickedFile>(
      (asset) =>
          () => CrossFileConverters.convertAssetEntity(asset),
    )
    .toList();
