// Modified by Cedarflake for Kaze: resolve platform destinations without guessing a storage volume.
import 'dart:io' show Directory, FileSystemException, Platform;

import 'package:flutter/foundation.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_isolates/util/content_uri_helper.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart' as path;

String destinationLabel(String destination) {
  if (ContentUriHelper.isDownloadsCollection(destination)) return t.settingsTab.receive.downloads;
  if (!destination.startsWith('content://')) {
    if (defaultTargetPlatform == TargetPlatform.windows && p.windows.isAbsolute(destination)) {
      return destination.replaceAll('/', '\\');
    }
    return destination;
  }
  final tree = ContentUriHelper.getPathFromTreeUri(destination);
  return tree == null ? destination : ContentUriHelper.getEntityNameFromPath(tree) ?? destination;
}

Future<String> getDefaultDestinationDirectory() async {
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      final downloads = await getDownloadsDirectoryAndroid();
      if (downloads == null || downloads.isEmpty) throw const FileSystemException('Downloads unavailable');
      return downloads;
    case TargetPlatform.iOS:
      return (await path.getApplicationDocumentsDirectory()).path;
    case TargetPlatform.linux:
    case TargetPlatform.macOS:
    case TargetPlatform.windows:
    case TargetPlatform.fuchsia:
      var downloadDir = await path.getDownloadsDirectory();
      if (downloadDir == null) {
        final home = Platform.environment[defaultTargetPlatform == TargetPlatform.windows ? 'USERPROFILE' : 'HOME'];
        if (home == null || home.isEmpty) throw const FileSystemException('Downloads unavailable');
        downloadDir = Directory('$home/Downloads');
      }
      try {
        // Downloads may be a link, including the macOS sandbox Downloads folder.
        return (await downloadDir.resolveSymbolicLinks()).replaceAll('\\', '/');
      } on FileSystemException {
        // Keep the path from the platform provider if it cannot be resolved.
      }
      return downloadDir.path.replaceAll('\\', '/');
  }
}

Future<String> getCacheDirectory() async {
  final dir = await path.getTemporaryDirectory();
  await dir.create(recursive: true);
  return dir.path;
}

/// Validate a user-supplied local folder without creating or deleting it.
Future<String?> existingAbsoluteDirectory(String path) async {
  if (!p.isAbsolute(path) || !await Directory(path).exists()) return null;
  return p.normalize(path).replaceAll('\\', '/');
}
