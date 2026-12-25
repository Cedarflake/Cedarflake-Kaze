// Modified by Cedarflake for Kaze: resolve approved directory containment.
import 'dart:io';

import 'package:localsend_isolates/src/task/server/storage/receive_name_policy.dart';
import 'package:localsend_isolates/util/android_channel.dart' as android_channel;
import 'package:localsend_isolates/util/file_path_helper.dart';
import 'package:path/path.dart' as p;

/// Refuses a directory whose path has become an alias, including a junction.
void requirePhysicalReceiveDirectory(String path) {
  if (!p.isAbsolute(path) ||
      FileSystemEntity.typeSync(path, followLinks: false) != FileSystemEntityType.directory ||
      !p.equals(Directory(path).resolveSymbolicLinksSync(), p.absolute(path))) {
    throw FileSystemException('Unsafe destination directory', path);
  }
}

/// If the name is already occupied, appends a number to the file name.
Future<(String, String?, String)> digestFilePathAndPrepareDirectory({
  required String parentDirectory,
  required String fileName,
  required Set<String> createdDirectories,
}) async {
  final components = sanitizeRelativeName(fileName);
  fileName = components.join('/');

  if (parentDirectory.startsWith('content://')) {
    final documentUri = await android_channel.createMissingDirectoriesAndroid(
      parentUri: parentDirectory,
      fileName: fileName,
      createdDirectories: createdDirectories,
    );

    // SAF only has a parent URI before the native provider creates the
    // file. History receives the real created URI from prepareSaf.
    return (documentUri, documentUri, components.last);
  }

  final actualFileName = components.last;

  // Only the user-selected directory is trusted. It may itself be a link the
  // user intentionally chose; pin its resolved location. Walk each peer-named
  // child one at a time, never creating through an existing alias/junction.
  final root = Directory(parentDirectory)..createSync(recursive: true);
  final physicalRoot = root.resolveSymbolicLinksSync();
  var dir = physicalRoot;
  requirePhysicalReceiveDirectory(dir);
  for (final component in components.take(components.length - 1)) {
    final child = p.join(dir, component);
    if (!p.isWithin(physicalRoot, child)) throw 'Path traversal detected';
    requirePhysicalReceiveDirectory(dir);
    if (FileSystemEntity.typeSync(child, followLinks: false) == FileSystemEntityType.notFound) {
      Directory(child).createSync();
    }
    requirePhysicalReceiveDirectory(child);
    dir = child;
  }

  String destinationPath;
  int counter = 1;
  do {
    destinationPath = counter == 1 ? p.join(dir, actualFileName) : p.join(dir, actualFileName.withCount(counter));
    counter++;
  } while (await FileSystemEntity.type(destinationPath, followLinks: false) != FileSystemEntityType.notFound);
  return (destinationPath, null, p.basename(destinationPath));
}

final _sdCardPathRegex = RegExp(r'^/storage/([A-Fa-f0-9]{4}-[A-Fa-f0-9]{4})(?:/(.*))?$');

class SdCardPath {
  final String sdCardId;
  final String path;

  SdCardPath(this.sdCardId, this.path);
}

/// Checks if the [path] is on the SD card and returns the SD card path.
/// Returns `null` if the [path] is not on the SD card.
/// Only works on Android.
SdCardPath? getSdCardPath(String path) {
  final match = _sdCardPathRegex.firstMatch(path);
  if (match == null) {
    return null;
  }
  return SdCardPath(match.group(1)!, match.group(2) ?? '');
}
