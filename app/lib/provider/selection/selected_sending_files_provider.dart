// Modified by Cedarflake for Kaze: deduplicate media across selection sources.
import 'dart:convert' show jsonDecode, utf8;
import 'dart:io';
import 'dart:typed_data';

import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/util/native/cache_helper.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' as android_channel;
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:localsend_app/util/send_ignore.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/rust/api/metadata.dart';
import 'package:localsend_isolates/util/content_uri_helper.dart';
import 'package:localsend_isolates/util/file_path_helper.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart' as p;
import 'package:refena_flutter/refena_flutter.dart';
import 'package:share_handler/share_handler.dart';
import 'package:uuid/uuid.dart';

final _logger = Logger('SelectedSendingFiles');
const _uuid = Uuid();

/// Manages files selected for sending.
/// Will stay alive even after a session has been completed to send the same files to another device.
final selectedSendingFilesProvider = ReduxProvider<SelectedSendingFilesNotifier, List<CrossFile>>((ref) {
  return SelectedSendingFilesNotifier(ref.notifier(currentReceiveBatchProvider));
});

class SelectedSendingFilesNotifier extends ReduxNotifier<List<CrossFile>> {
  SelectedSendingFilesNotifier(this._received);

  final CurrentReceiveBatch _received;

  @override
  List<CrossFile> init() => [];

  /// Commit each pick once, only after its contents have been read successfully.
  List<CrossFile> combine(Iterable<CrossFile> incoming, {required bool replace}) {
    if (incoming.isEmpty) return state;
    final result = <CrossFile>[if (!replace) ...state];
    final paths = result.map((item) => item.path).whereType<String>().toSet();
    for (final file in incoming) {
      if (file.asset != null) {
        if (result.any((other) => other.isSameFile(otherFile: file))) continue;
        if (file.path != null) paths.add(file.path!);
      } else if (file.path != null && !paths.add(file.path!)) {
        continue;
      }
      result.add(file);
    }
    if (replace) _received.clear();
    return List.unmodifiable(result);
  }
}

CrossFile messageFile(String message) {
  final List<int> bytes = utf8.encode(message);
  return CrossFile(
    name: '${_uuid.v4()}.txt',
    fileType: FileType.text,
    size: bytes.length,
    thumbnail: null,
    asset: null,
    path: null,
    bytes: bytes,
    lastModified: null,
    lastAccessed: null,
  );
}

/// Adds a message.
class AddMessageAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final String message;
  final int? index;
  final bool replace;

  AddMessageAction({
    this.replace = false,
    required this.message,
    this.index,
  });

  @override
  List<CrossFile> reduce() {
    final file = messageFile(message);
    if (replace) return notifier.combine([file], replace: true);
    return List.unmodifiable(
      [
        ...state,
      ]..insert(index ?? state.length, file),
    );
  }
}

/// Updates a message.
class UpdateMessageAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final String message;
  final int index;

  UpdateMessageAction({
    required this.message,
    required this.index,
  });

  @override
  List<CrossFile> reduce() {
    dispatch(RemoveSelectedFileAction(index));
    dispatch(AddMessageAction(message: message, index: index));
    return state;
  }
}

/// Adds a binary file to the list.
/// During the sending process, the file will be read from the memory.
class AddBinaryAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final Uint8List bytes;
  final FileType fileType;
  final String fileName;

  final bool replace;

  AddBinaryAction({
    this.replace = false,
    required this.bytes,
    required this.fileType,
    required this.fileName,
  });

  @override
  List<CrossFile> reduce() {
    final file = CrossFile(
      name: fileName,
      fileType: fileType,
      size: bytes.length,
      thumbnail: fileType == FileType.image ? bytes : null,
      asset: null,
      path: null,
      bytes: bytes,
      lastModified: null,
      lastAccessed: null,
    );

    return notifier.combine([file], replace: replace);
  }
}

/// Adds one or more files to the list.
class AddFilesAction<T> extends AsyncReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final Iterable<T> files;
  final Future<CrossFile> Function(T) converter;

  final bool replace;

  AddFilesAction({
    this.replace = false,
    required this.files,
    required this.converter,
  });

  @override
  Future<List<CrossFile>> reduce() async {
    final newFiles = <CrossFile>[];
    for (final file in files) {
      // we do it sequential because there are bugs
      //  https://github.com/fluttercandies/flutter_photo_manager/issues/589

      newFiles.add(await converter(file));
    }
    return notifier.combine(newFiles, replace: replace);
  }
}

Future<List<CrossFile>> _directoryFiles(String directoryPath) async {
  _logger.info('Reading files in $directoryPath');
  final newFiles = <CrossFile>[];
  final directoryName = p.basename(directoryPath);
  final sendIgnore = SendIgnore();
  await for (final entity in Directory(directoryPath).list(recursive: true)) {
    if (entity is File) {
      final innerRelative = p.relative(entity.path, from: directoryPath).replaceAll('\\', '/');
      final relative = '$directoryName/$innerRelative';
      if (sendIgnore.isIgnoreFile(p.basename(entity.path))) {
        sendIgnore.loadIgnoreContent(
          parentPath: innerRelative.contains('/') ? p.dirname(innerRelative) : null,
          ignoreContents: await entity.readAsLines(),
        );
        _logger.info('Loaded ignore file: $innerRelative');
        continue;
      } else if (sendIgnore.isIgnored(innerRelative)) {
        _logger.info('Ignored: $innerRelative');
        continue;
      }

      _logger.info('Add file $relative');

      final metadata = await readFileMetadata(path: entity.path);
      final file = CrossFile(
        name: relative,
        fileType: relative.guessFileType(),
        size: entity.lengthSync(),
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

class AddDirectoryAction extends AsyncReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final String directoryPath;
  final bool replace;

  AddDirectoryAction(this.directoryPath, {this.replace = false});

  @override
  Future<List<CrossFile>> reduce() async {
    final files = await _directoryFiles(directoryPath);
    return notifier.combine(files, replace: replace);
  }
}

/// A special [AddDirectoryAction] specifically for Android.
class AddAndroidDirectoryAction extends AsyncReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  final android_channel.PickDirectoryResult result;

  AddAndroidDirectoryAction(this.result);

  @override
  Future<List<CrossFile>> reduce() async {
    final newFiles = <CrossFile>[];
    _logger.info('Reading files in ${result.directoryUri}');

    final basePath = ContentUriHelper.getPathFromTreeUri(result.directoryUri);
    if (basePath == null) {
      _logger.warning('Could not get base path from ${result.directoryUri}');
      return state;
    }
    final folderName = ContentUriHelper.getEntityNameFromPath(basePath);
    if (folderName == null) {
      _logger.warning('Could not get folder name from $basePath');
      return state;
    }

    for (final file in result.files) {
      final relative = ContentUriHelper.guessRelativePathFromPickedFileContentUri(
        folderContentUri: result.directoryUri,
        basePath: basePath,
        folderName: folderName,
        uri: file.uri,
      );
      if (relative == null) {
        _logger.warning('Could not get relative path from ${file.uri}');
        continue;
      }
      _logger.info('Add file $relative (${file.uri})');

      final crossFile = CrossFile(
        name: relative,
        fileType: file.name.guessFileType(),
        size: file.size,
        thumbnail: null,
        asset: null,
        path: file.uri,
        bytes: null,
        // SAF only provides milliseconds, so there is no point statting in Rust.
        lastModified: file.lastModified,
        lastAccessed: null,
      );

      final isAlreadySelect = state.any((element) => element.isSameFile(otherFile: crossFile));
      if (!isAlreadySelect) {
        newFiles.add(crossFile);
      }
    }

    return List.unmodifiable([
      ...state,
      ...newFiles,
    ]);
  }
}

/// Removes a file at the given [index].
class RemoveSelectedFileAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> with GlobalActions {
  final int index;

  RemoveSelectedFileAction(this.index);

  @override
  List<CrossFile> reduce() {
    return List<CrossFile>.unmodifiable([...state]..removeAt(index));
  }

  @override
  void after() {
    if (state.isEmpty) {
      global.dispatchAsync(ClearCacheAction()); // ignore: discarded_futures
    }
  }
}

/// Loads the selection from the arguments of the app start.
/// Returns `true` if files were added.
class LoadSelectionFromArgsAction extends AsyncReduxActionWithResult<SelectedSendingFilesNotifier, List<CrossFile>, bool> {
  final List<String> args;

  final bool replace;

  LoadSelectionFromArgsAction(this.args, {this.replace = false});

  @override
  Future<(List<CrossFile>, bool)> reduce() async {
    final incoming = <CrossFile>[];
    bool filesAdded = false;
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
        filesAdded = true;
        continue;
      }
      if (nextText) {
        nextText = false;
        if (arg.trim().isNotEmpty) {
          incoming.add(messageFile(arg.trim()));
          filesAdded = true;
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
        filesAdded = true;
      } else if (directory.existsSync()) {
        incoming.addAll(await _directoryFiles(arg));
        filesAdded = true;
      }
    }

    return (notifier.combine(incoming, replace: replace), filesAdded);
  }
}

/// Removes all files from the list.
class ClearSelectionAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> with GlobalActions {
  ClearSelectionAction({this.allowUndo = false});

  final bool allowUndo;

  @override
  List<CrossFile> reduce() {
    return allowUndo ? List<CrossFile>.unmodifiable([]) : const [];
  }

  @override
  void after() {
    // A dismissed draft can contain a camera or picker cache file. Leave it
    // for normal cache cleanup so Undo cannot restore a deleted selection.
    if (allowUndo) return;
    global.dispatchAsync(ClearCacheAction()); // ignore: discarded_futures
  }
}

class RestoreSelectionAction extends ReduxAction<SelectedSendingFilesNotifier, List<CrossFile>> {
  RestoreSelectionAction(this.files);
  final List<CrossFile> files;

  @override
  List<CrossFile> reduce() => state.isEmpty ? files : state;
}
