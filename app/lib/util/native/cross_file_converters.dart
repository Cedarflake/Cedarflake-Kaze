// Modified by Cedarflake for Kaze: use the gallery timestamp, not the exported copy's.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:localsend_app/model/apk_source.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' as android_channel;
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/rust/api/metadata.dart';
import 'package:localsend_isolates/util/file_path_helper.dart';
import 'package:share_handler/share_handler.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

/// Utility functions to convert third party models to common [CrossFile] model.
class CrossFileConverters {
  static String? galleryModified(int? seconds) {
    if (seconds == null || seconds <= 0 || seconds > 253402300799) return null;
    return DateTime.fromMillisecondsSinceEpoch(seconds * 1000, isUtc: true).toIso8601String();
  }

  static Future<CrossFile> convertAssetEntity(AssetEntity asset) async {
    final file = (await asset.originFile)!;
    final android = defaultTargetPlatform == TargetPlatform.android;
    final metadata = android ? null : await readFileMetadata(path: file.path);
    return CrossFile(
      name: await asset.titleAsync,
      fileType: asset.type == AssetType.video ? FileType.video : FileType.image,
      size: await file.length(),
      thumbnail: null,
      asset: asset,
      path: file.path,
      bytes: null,
      lastModified: android ? galleryModified(asset.modifiedDateSecond) : metadata?.modified,
      lastAccessed: metadata?.accessed,
    );
  }

  static Future<CrossFile> convertXFile(XFile file, {bool fromClipboard = false}) async {
    final metadata = kIsWeb || fromClipboard ? null : await readFileMetadata(path: file.path);
    final clipboard = !kIsWeb && fromClipboard ? await readClipboardMetadata(path: file.path) : null;
    if (!kIsWeb && fromClipboard && clipboard == null) throw const FileSystemException('Clipboard source unavailable or changed');
    return CrossFile(
      name: file.name,
      fileType: file.name.guessFileType(),
      size: clipboard?.size.toInt() ?? await file.length(),
      thumbnail: null,
      asset: null,
      path: kIsWeb ? null : file.path,
      bytes: kIsWeb ? await file.readAsBytes() : null, // we can fetch it now because in Web it is already there
      fromClipboard: fromClipboard,
      clipboardIdentity: clipboard?.identity,
      lastModified: clipboard?.modified ?? metadata?.modified,
      lastAccessed: clipboard?.accessed ?? metadata?.accessed,
    );
  }

  static Future<CrossFile> convertFile(File file) async {
    final metadata = await readFileMetadata(path: file.path);
    return CrossFile(
      name: file.path.fileName,
      fileType: file.path.fileName.guessFileType(),
      size: await file.length(),
      thumbnail: null,
      asset: null,
      path: file.path,
      bytes: null,
      lastModified: metadata?.modified,
      lastAccessed: metadata?.accessed,
    );
  }

  static Future<CrossFile> convertFileInfo(android_channel.FileInfo file) async {
    // Providers with no known stream length are copied to a local file by AndroidShares.
    final cached = File(file.uri).isAbsolute ? await FileStat.stat(file.uri) : null;
    if (cached != null && (cached.type != FileSystemEntityType.file || cached.size != file.size)) {
      throw const FileSystemException('Shared file is no longer available');
    }
    return CrossFile(
      name: file.name,
      fileType: file.name.guessFileType(),
      size: file.size,
      thumbnail: null,
      asset: null,
      path: file.uri,
      bytes: null,
      cachedModifiedMs: cached?.modified.millisecondsSinceEpoch,
      // SAF only provides milliseconds, so there is no point statting in Rust.
      lastModified: file.lastModified,
      lastAccessed: null,
    );
  }

  static Future<CrossFile> convertSharedAttachment(SharedAttachment attachment) => convertSharedPath(attachment.path);

  static Future<CrossFile> convertSharedPath(String path) async {
    final file = File(path);
    final fileName = path.fileName;
    final metadata = await readFileMetadata(path: file.path);
    return CrossFile(
      name: fileName,
      fileType: fileName.guessFileType(),
      size: await file.length(),
      thumbnail: null,
      asset: null,
      path: file.path,
      bytes: null,
      lastModified: metadata?.modified,
      lastAccessed: metadata?.accessed,
    );
  }

  static Future<CrossFile> convertApplication(ApkSource app) async {
    final file = File(app.apkFilePath);
    return CrossFile(
      name: '${app.appName.trim()} - v${app.versionName}.apk',
      fileType: FileType.apk,
      thumbnail: app.icon,
      size: await file.length(),
      asset: null,
      path: app.apkFilePath,
      bytes: null,
      lastModified: null,
      lastAccessed: null,
    );
  }
}
