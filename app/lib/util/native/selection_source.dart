// Modified by Cedarflake for Kaze: keep recursive selection inside the chosen folder.
import 'dart:convert' show jsonDecode;
import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/cross_file_message.dart';
import 'package:localsend_app/model/selection_source.dart';
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:localsend_app/util/send_ignore.dart';
import 'package:localsend_isolates/rust/api/metadata.dart';
import 'package:localsend_isolates/util/file_path_helper.dart';
import 'package:path/path.dart' as p;
import 'package:share_handler/share_handler.dart';

/// Native file/source discovery, metadata and launch payload decoding.
/// The application commits the completed CrossFiles, never a File/Directory.
class NativeSelectionSource implements SelectionSource {
  const NativeSelectionSource();

  @override
  Future<List<CrossFile>> readDirectory(String directoryPath) async {
    final newFiles = <CrossFile>[];
    final directoryName = p.basename(directoryPath);
    final sendIgnore = SendIgnore();
    await for (final entity in Directory(directoryPath).list(recursive: true, followLinks: false)) {
      if (entity is File) {
        final innerRelative = p.relative(entity.path, from: directoryPath).replaceAll('\\', '/');
        final relative = '$directoryName/$innerRelative';
        if (sendIgnore.isIgnoreFile(p.basename(entity.path))) {
          sendIgnore.loadIgnoreContent(
            parentPath: innerRelative.contains('/') ? p.dirname(innerRelative) : null,
            ignoreContents: await entity.readAsLines(),
          );
          continue;
        } else if (sendIgnore.isIgnored(innerRelative)) {
          continue;
        }

        final metadata = await readFileMetadata(path: entity.path);
        final file = CrossFile(
          name: relative,
          fileType: relative.guessFileType(),
          size: await entity.length(),
          thumbnail: null,
          asset: null,
          path: entity.path,
          bytes: null,
          lastModified: metadata?.modified,
          lastAccessed: metadata?.accessed,
        );

        newFiles.add(file);
      }
    }

    return newFiles;
  }

  @override
  Future<LaunchSelection> readArguments(List<String> args) async {
    final incoming = <CrossFile>[];
    var missing = false;
    var emptyFolder = false;
    bool nextShare = false;
    bool nextText = false;
    for (final arg in args) {
      if (arg == '--share') {
        nextShare = true;
        continue;
      }
      if (arg == '--text' || arg == '-t') {
        nextText = true;
        continue;
      }
      if (nextShare) {
        nextShare = false;
        final json = jsonDecode(arg);
        final SharedMedia payload = SharedMedia.decode(json);
        final message = payload.content;
        if (message != null && message.trim().isNotEmpty) {
          incoming.add(messageFile(message));
        }
        for (final attachment in payload.attachments?.whereType<SharedAttachment>() ?? const <SharedAttachment>[]) {
          incoming.add(await CrossFileConverters.convertSharedAttachment(attachment));
        }
        continue;
      }
      if (nextText) {
        nextText = false;
        if (arg.trim().isNotEmpty) {
          incoming.add(messageFile(arg.trim()));
        }
        continue;
      }
      if (arg.startsWith('-')) {
        continue;
      }

      final file = File(arg);
      final directory = Directory(arg);

      if (file.existsSync()) {
        incoming.add(await CrossFileConverters.convertFile(file));
      } else if (directory.existsSync()) {
        final files = await readDirectory(arg);
        if (files.isEmpty) emptyFolder = true;
        incoming.addAll(files);
      } else {
        missing = true;
      }
    }

    return (files: incoming, missing: missing, emptyFolder: emptyFolder);
  }

  @override
  Future<({List<String> directories, List<DroppedSource> files})> classifyDropped(List<DroppedSource> items) async {
    final directories = <String>[];
    final files = <DroppedSource>[];
    for (final item in items) {
      if (await Directory(item.path).exists()) {
        directories.add(item.path);
      } else {
        files.add(item);
      }
    }
    return (directories: directories, files: files);
  }
}

/// Preserve the native picker object's name, length and browser bytes via
/// its original converter, without exposing it to the selection workflow.
List<DroppedSource> captureDroppedSources(List<XFile> files) => [
  for (final file in files) DroppedSource(path: file.path, readFile: () => CrossFileConverters.convertXFile(file)),
];
