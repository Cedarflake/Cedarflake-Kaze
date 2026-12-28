import 'dart:async';

import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/cross_file_message.dart';
import 'package:localsend_app/model/share/android_channel.dart';
import 'package:localsend_app/model/share/share_intake_port.dart';
import 'package:logging/logging.dart';

enum SharePlatform { android, ios, macos, other }

typedef IntakeActive = bool Function();

/// A subscription belongs to one engine. Only the latest mount may publish
/// a draft or report an error. Accepted transfers have a separate lifetime.
final class WorkspaceShareIntake {
  WorkspaceShareIntake({
    required this._platform,
    required this._intake,
    required this._openFiles,
    required this._insertText,
    required this._showWindow,
    required this._restoreCamera,
    required this._dispatchAndroid,
    required this._dispatchIos,
    required this._setOpening,
  });

  static final _logger = Logger('ShareIntake');
  final SharePlatform _platform;
  final ShareIntakePort _intake;
  final Future<void> Function(List<String>? paths, IntakeActive current) _openFiles;
  final void Function(List<String>) _insertText;
  final Future<void> Function() _showWindow;
  final Future<bool> Function(IntakeActive current) _restoreCamera;
  // Dispatch returns the number of skipped attachments that still need a
  // workspace notice. A visible share sheet reports its own partial failures.
  final Future<int> Function(AndroidShareEvent, IntakeActive current) _dispatchAndroid;
  final Future<int> Function(IosSharePayload, IntakeActive current) _dispatchIos;
  final void Function(bool opening) _setOpening;
  StreamSubscription<void>? _mobile;
  StreamSubscription<List<String>>? _macFiles;
  StreamSubscription<List<String>>? _macStrings;
  Future<void>? _canceling;
  Future<void>? _closing;
  bool _closed = false;
  Object? _mount;

  Future<void> start({required bool appStart, required void Function() onShareFailed}) async {
    if (_closed) return;
    final remount = _mount != null;
    final mount = _mount = Object();
    bool current() => identical(_mount, mount) && !_closed;

    void reportFailure(Object error, StackTrace stack) {
      if (!current()) return;
      _logger.warning('Could not read shared items', error, stack);
      onShareFailed();
    }

    if (_platform == SharePlatform.macos) {
      if (appStart) {
        _macFiles ??= _intake.macFiles.listen((files) {
          if (!_closed) unawaited(_openFiles(files, () => !_closed).catchError(reportFailure));
        }, onError: reportFailure);
        _macStrings ??= _intake.macStrings.listen((items) {
          if (!_closed) _insertText(items);
        }, onError: reportFailure);
        await _intake.setupMacActivation(
          onShowWindow: () async {
            if (!_closed) await _showWindow();
          },
        );
      }
      return;
    }
    if (appStart) await _openFiles(null, current);
    if (!current() || _platform == SharePlatform.other) return;
    if (remount) _setOpening(false);
    if (_platform == SharePlatform.android && appStart) await _restoreCamera(current);
    if (!current()) return;
    await _cancelMobile();
    if (!current()) return;

    if (_platform == SharePlatform.android) {
      _mobile = _intake
          .listenAndroid()
          .asyncMap((event) async {
            if (!current()) return;
            final skipped = await _dispatchAndroid(event, current);
            if (current() && skipped > 0) onShareFailed();
          })
          .listen(
            null,
            onError: (Object error, StackTrace stack) {
              if (current()) _setOpening(false);
              reportFailure(error, stack);
            },
          );
      return;
    }

    Future<void> readAttachments(IosSharePayload payload) async {
      if (!current()) return;
      _setOpening(true);
      try {
        final skipped = await _dispatchIos(payload, current);
        if (current() && skipped > 0) onShareFailed();
      } finally {
        if (identical(_mount, mount)) _setOpening(false);
      }
    }

    final feed = _intake.openIosFeed();
    // Live media is a broadcast stream. Subscribe before awaiting the
    // plugin's initial result, then deliver both sources in arrival order.
    final initial = appStart ? Future.sync(feed.initialMedia) : null;
    final ready = Completer<void>();
    _mobile = feed.liveMedia
        .asyncMap((payload) async {
          await ready.future;
          await readAttachments(payload);
        })
        .listen(null, onError: reportFailure);
    try {
      final payload = await initial;
      if (payload != null && current()) ready.complete(readAttachments(payload).catchError(reportFailure));
    } catch (error, stack) {
      reportFailure(error, stack);
    } finally {
      if (!ready.isCompleted) ready.complete();
    }
  }

  Future<void>? _cancelMobile() {
    final previous = _mobile;
    _mobile = null;
    if (previous != null) _canceling = _cancel(previous);
    return _canceling;
  }

  Future<void> _cancel(StreamSubscription<Object?> subscription) async {
    try {
      await subscription.cancel();
    } catch (error, stack) {
      _logger.warning('Could not close the share subscription', error, stack);
    }
  }

  Future<void> close() {
    _closed = true;
    return _closing ??= Future.wait<void>([
      ?_cancelMobile(),
      if (_macFiles case final files?) _cancel(files),
      if (_macStrings case final strings?) _cancel(strings),
    ]).then<void>((_) {});
  }
}

/// Keep source order and import each URI or attachment path once. A retired
/// read must not open additional sources granted to a different activity.
Future<({List<CrossFile> files, int skipped})> sharedFiles<T>({
  required String? text,
  required Iterable<T> attachments,
  required String Function(T) key,
  required Future<CrossFile> Function(T) read,
  required IntakeActive current,
}) async {
  final seen = <String>{};
  final files = <CrossFile>[if (text != null && text.trim().isNotEmpty) messageFile(text)];
  var skipped = 0;
  for (final item in attachments) {
    if (!current()) break;
    if (!seen.add(key(item))) continue;
    // A provider can revoke one attachment between the share intent and
    // metadata lookup. Preserve the order of the other readable items.
    try {
      files.add(await read(item));
    } on Exception {
      skipped++;
    }
  }
  return current() ? (files: List<CrossFile>.unmodifiable(files), skipped: skipped) : (files: const <CrossFile>[], skipped: 0);
}
