// Modified by Cedarflake for Kaze: show the system destination label.
import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/gestures.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/feature/transfer/session_commands.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/received_content.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transfer_session_commands_provider.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/native/taskbar_helper.dart';
import 'package:localsend_app/util/notification_strings.dart';
import 'package:localsend_app/util/ui/nav_bar_padding.dart';
import 'package:localsend_app/util/ui/open_file.dart';
import 'package:localsend_app/util/ui/transfer_feedback.dart';
import 'package:localsend_app/widget/dialogs/cancel_session_dialog.dart';
import 'package:localsend_app/widget/dialogs/error_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/file_thumbnail.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:localsend_isolates/util/file_speed_helper.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

/// Extra space needed below the file list while the progress details are expanded.
const _advancedProgressPanelExtraPadding = 100.0;

class ProgressPage extends StatefulWidget {
  final bool showAppBar;
  final bool closeSessionOnClose;
  final String sessionId;
  final ProgressDirection direction;
  ProgressSessionRef get sessionRef => (direction: direction, sessionId: sessionId);

  const ProgressPage({
    required this.showAppBar,
    required this.closeSessionOnClose,
    required this.sessionId,
    required this.direction,
  });

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> with Refena {
  int _lastRemainingTimeUpdate = 0; // millis since epoch
  String? _remainingTime;
  SessionStatus? _lastStatus;

  // If [autoFinish] is enabled, we wait a few seconds before automatically closing the session.
  int _finishCounter = 3;
  Timer? _finishTimer;
  Timer? _wakelockPlusTimer;

  bool _advanced = false;
  bool _exiting = false;
  bool _closingRoute = false;

  /// On Android the foreground service keeps the process and the connection alive,
  /// so there is no reason to also keep the screen on.
  bool get _useWakelock => checkPlatformIsNot([TargetPlatform.android]);

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_useWakelock) {
        try {
          unawaited(WakelockPlus.enable());
        } catch (_) {}

        // Poll for completion and disable once. Do not repeatedly acquire
        // Linux's D-Bus inhibitor (issue #3209).
        _wakelockPlusTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
          if (!mounted) return timer.cancel();
          final status = ref.read(transferSessionCommandsProvider).progressSession(widget.sessionRef).state?.status;
          if (status == SessionStatus.sending || status == SessionStatus.waiting) return;
          timer.cancel();
          try {
            unawaited(WakelockPlus.disable());
          } catch (_) {}
        });
      }

      if (ref.read(settingsProvider).autoFinish) {
        _finishTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
          if (!mounted) return timer.cancel();
          final actions = ref.read(transferSessionCommandsProvider);
          final transfer = ref.read(fileTransferProvider);
          final finished = actions.canAutoFinishProgress(
            widget.sessionRef,
            (id) => transfer.getStatus(sessionId: widget.sessionId, fileId: id),
          );
          if (!finished || _exiting || _closingRoute || ModalRoute.isCurrentOf(context) != true) {
            if (_finishCounter != 3) setState(() => _finishCounter = 3);
            return;
          }
          if (_finishCounter == 1) {
            timer.cancel();
            unawaited(_exit(closeSession: true));
          } else {
            setState(() => _finishCounter--);
          }
        });
      }
    });
  }

  void _closeOwnRoute(ModalRoute<dynamic> route) {
    if (_closingRoute || !route.isActive || route.isFirst) return;
    final navigator = route.navigator;
    if (navigator == null) return;
    _closingRoute = true;
    if (route.isCurrent) {
      navigator.pop();
    } else {
      navigator.removeRoute(route);
    }
  }

  Future<void> _exit({required bool closeSession}) async {
    if (_exiting || _closingRoute || !mounted) return;
    final route = ModalRoute.of(context);
    if (route == null || !route.isCurrent) return;
    final session = widget.sessionRef;
    final actions = ref.read(transferSessionCommandsProvider);
    final plan = actions.progressExitPlan(session, closeSession: closeSession);
    _exiting = true;
    try {
      if (!plan.keepSession && (plan.displayed?.status == SessionStatus.sending || plan.displayed?.status == SessionStatus.waiting)) {
        if (await showTransferSheet<bool>(context, const CancelSessionDialog()) != true) return;
      }
      if (!mounted || widget.sessionRef != session || !route.isActive) return;
      if (actions.applyProgressExit(plan)) _closeOwnRoute(route);
    } finally {
      if (mounted && !_closingRoute) {
        setState(() => _exiting = false);
      } else {
        _exiting = false;
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
    _finishTimer?.cancel();
    _wakelockPlusTimer?.cancel();
    TaskbarHelper.clearProgressBar(); // ignore: discarded_futures
    if (_useWakelock) {
      try {
        WakelockPlus.disable(); // ignore: discarded_futures
      } catch (_) {}
    }
  }

  @override
  Widget build(BuildContext context) {
    final transferNotifier = ref.watch(fileTransferProvider);
    // Keep all fields and file rows from the exact same directional snapshot.
    // No select: comparing a deep file map on every state change is expensive.
    final snapshot = selectProgressSession(widget.sessionRef, ref.watch(serverProvider), ref.watch(sendProvider));
    final receiveSession = snapshot.receive;
    final sendSession = snapshot.send;
    final commonSessionState = snapshot.state;
    if (commonSessionState == null) {
      final route = ModalRoute.of(context);
      final session = widget.sessionRef;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _exiting || _closingRoute || widget.sessionRef != session || route == null) return;
        if (ref.read(transferSessionCommandsProvider).progressSession(session).state == null) _closeOwnRoute(route);
      });
      return const Scaffold(body: SizedBox());
    }

    final files = snapshot.files;
    final selectedFiles = files
        .where((f) => transferNotifier.getStatus(sessionId: widget.sessionId, fileId: f.id) != FileStatus.skipped)
        .map((f) => f.id)
        .toSet();
    final totalBytes = files.where((f) => selectedFiles.contains(f.id)).fold<int>(0, (prev, curr) => prev + curr.size);
    final currBytes = files.fold<int>(
      0,
      (prev, curr) => prev + ((transferNotifier.getProgress(sessionId: widget.sessionId, fileId: curr.id) * curr.size).round()),
    );
    final status = commonSessionState.status;

    if (status == SessionStatus.sending) {
      // ignore: discarded_futures
      TaskbarHelper.setProgressBar(currBytes, totalBytes);
    } else if (status != _lastStatus) {
      _lastStatus = status;
      // ignore: discarded_futures
      TaskbarHelper.visualizeStatus(status);
    }

    final title = widget.direction == ProgressDirection.incoming ? t.progressPage.titleReceiving : t.progressPage.titleSending;
    final startTime = commonSessionState.startTime;
    final endTime = commonSessionState.endTime;
    final speedInBytes = measureSpeed(startTime: startTime, endTime: endTime, bytes: currBytes);
    if (speedInBytes != null) {
      final now = DateTime.now().millisecondsSinceEpoch;
      if (now - _lastRemainingTimeUpdate >= 1000) {
        _remainingTime = getRemainingTime(bytesPerSeconds: speedInBytes, remainingBytes: totalBytes - currBytes, strings: notificationStrings);
        _lastRemainingTimeUpdate = now;
      }
    }

    final finishedCount = transferNotifier.getStatuses(widget.sessionId).where((s) => s == FileStatus.finished).length;

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          // Already popped.
          // Because the user cannot pop this page, we can safely assume that all sessions are closed if they should be.
          return;
        }
        unawaited(_exit(closeSession: widget.closeSessionOnClose));
      },
      canPop: false,
      child: Scaffold(
        appBar: widget.showAppBar
            ? AppBar(
                title: Text(title),
              )
            : null,
        body: Stack(
          children: [
            ListView.builder(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 20,
                bottom: 150 + (_advanced ? _advancedProgressPanelExtraPadding : 0) + getNavBarPadding(context),
                left: 15,
                right: 30,
              ),
              itemCount: files.length + 2,
              itemBuilder: (context, index) {
                if (index == 0) {
                  // title
                  if (widget.showAppBar) {
                    return Container();
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: Theme.of(context).textTheme.titleLarge),
                        if (checkPlatformWithFileSystem() && receiveSession != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: '${t.settingsTab.receive.destination}: ',
                                    style: const TextStyle(color: Colors.grey),
                                  ),
                                  TextSpan(
                                    text: destinationLabel(receiveSession.destinationDirectory),
                                    style: TextStyle(
                                      color: checkPlatform([TargetPlatform.iOS]) ? Colors.grey : Theme.of(context).colorScheme.primary,
                                    ),
                                    recognizer: checkPlatform([TargetPlatform.iOS])
                                        ? null
                                        : (TapGestureRecognizer()
                                            ..onTap = () async {
                                              await openFolder(folderPath: receiveSession.destinationDirectory);
                                            }),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                }

                if (index == 1) {
                  // error card
                  final problem = sendSession?.issue?.feedback;
                  if (problem == null) {
                    return Container();
                  }

                  return Text([problem.title, problem.hint].join('\n'), style: Theme.of(context).textTheme.bodyMedium);
                }

                final file = files[index - 2];
                final String fileName = receiveSession?.files[file.id]?.desiredName ?? file.fileName;

                final fileStatus = transferNotifier.getStatus(sessionId: widget.sessionId, fileId: file.id);
                final savedToGallery = receiveSession?.files[file.id]?.savedToGallery ?? false;

                final String? filePath;
                if (receiveSession != null && fileStatus == FileStatus.finished && !savedToGallery) {
                  filePath = receiveSession.files[file.id]?.path;
                } else if (sendSession != null) {
                  filePath = sendSession.files[file.id]?.path;
                } else {
                  filePath = null;
                }

                final message = file.fileType == FileType.text ? sendSession?.files[file.id]?.bytes : null;
                final label = message == null
                    ? ReceivedContent.displayName(ReceivedContent.publishedName(fileName, receiveSession == null ? null : filePath))
                    : createMessageLabel(message);
                final String? errorMessage;
                if (receiveSession != null) {
                  errorMessage = receiveSession.files[file.id]?.errorMessage;
                } else if (sendSession != null) {
                  errorMessage = sendSession.files[file.id]?.errorMessage;
                } else {
                  errorMessage = null;
                }

                final Uint8List? thumbnail;
                final AssetEntity? asset;
                if (sendSession != null) {
                  thumbnail = sendSession.files[file.id]?.thumbnail;
                  asset = sendSession.files[file.id]?.asset;
                } else {
                  thumbnail = null;
                  asset = null;
                }

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    splashColor: Colors.transparent,
                    splashFactory: NoSplash.splashFactory,
                    highlightColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    onTap: filePath != null && receiveSession != null ? () => openFile(context, file.fileType, filePath!, fileName: fileName) : null,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SmartFileThumbnail(
                          bytes: thumbnail,
                          asset: asset,
                          path: filePath,
                          fileType: file.fileType,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      label,
                                      style: const TextStyle(fontSize: 16, height: 1),
                                      maxLines: 1,
                                      overflow: TextOverflow.fade,
                                      softWrap: false,
                                    ),
                                  ),
                                  Text(' (${file.size.asReadableFileSize})', style: const TextStyle(fontSize: 16, height: 1)),
                                ],
                              ),
                              const SizedBox(height: 5),
                              if (fileStatus == FileStatus.sending)
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: LinearProgressIndicator(
                                    value: transferNotifier.getProgress(sessionId: widget.sessionId, fileId: file.id),
                                  ),
                                )
                              else
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        savedToGallery ? t.progressPage.savedToGallery : fileStatus.label,
                                        style: TextStyle(color: fileStatus.getColor(context), height: 1),
                                      ),
                                    ),
                                    if (errorMessage != null)
                                      ErrorInfoButton(
                                        issue: TransferIssue.identify(
                                          errorMessage,
                                          fallback: receiveSession == null ? TransferIssue.send : TransferIssue.receive,
                                        ),
                                      ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                        if (sendSession != null &&
                            status == SessionStatus.finishedWithErrors &&
                            sendSession.files[file.id]?.token != null &&
                            fileStatus == FileStatus.failed)
                          IconButton(
                            icon: const Icon(Symbols.refresh_rounded),
                            onPressed: () => ref.notifier(sendProvider).retryFile(sessionId: widget.sessionId, file: sendSession.files[file.id]!),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
            SafeArea(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 15, right: 15, bottom: 5, top: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            status.getLabel(
                              remainingTime: _remainingTime ?? '-',
                            ),
                            style: const TextStyle(fontSize: 20),
                          ),
                          const SizedBox(height: 5),
                          TweenAnimationBuilder(
                            tween: Tween<double>(begin: 0, end: totalBytes == 0 ? 0 : currBytes / totalBytes),
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeOut,
                            builder: (context, value, child) {
                              return LinearProgressIndicator(value: value);
                            },
                          ),
                          AnimatedCrossFade(
                            crossFadeState: _advanced ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                            duration: const Duration(milliseconds: 200),
                            alignment: Alignment.topLeft,
                            firstChild: Container(),
                            secondChild: Padding(
                              padding: const EdgeInsets.only(top: 10, bottom: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    t.progressPage.total.count(
                                      curr: finishedCount,
                                      n: selectedFiles.length,
                                    ),
                                  ),
                                  Text(
                                    t.progressPage.total.size(
                                      curr: currBytes.asReadableFileSize,
                                      n: totalBytes.asReadableFileSize,
                                    ),
                                  ),
                                  if (speedInBytes != null)
                                    Text(
                                      t.progressPage.total.speed(
                                        speed: speedInBytes.asReadableFileSize,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton.icon(
                                style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.onSurface),
                                onPressed: () {
                                  setState(() => _advanced = !_advanced);
                                },
                                icon: const Icon(Symbols.info_rounded),
                                label: Text(_advanced ? t.general.hide : t.general.advanced),
                              ),
                              TextButton.icon(
                                style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.onSurface),
                                onPressed: () => _exit(closeSession: true),
                                icon: Icon(status == SessionStatus.sending ? Symbols.close_rounded : Symbols.check_circle_rounded),
                                label: Text(
                                  status == SessionStatus.sending
                                      ? t.general.cancel
                                      : _finishTimer != null
                                      ? '${t.general.done} ($_finishCounter)'
                                      : t.general.done,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension on FileStatus {
  String get label {
    switch (this) {
      case FileStatus.queue:
        return t.general.queue;
      case FileStatus.skipped:
        return t.general.skipped;
      case FileStatus.sending:
        return ''; // progress bar will be showed here
      case FileStatus.failed:
        return t.failures.summary;
      case FileStatus.canceled:
        return t.general.cancel;
      case FileStatus.finished:
        return t.general.done;
    }
  }

  Color getColor(BuildContext context) {
    switch (this) {
      case FileStatus.queue:
        return Theme.of(context).colorScheme.primary;
      case FileStatus.skipped:
      case FileStatus.canceled:
        return Colors.grey;
      case FileStatus.sending:
        return Theme.of(context).colorScheme.primary;
      case FileStatus.failed:
        return Theme.of(context).colorScheme.warning;
      case FileStatus.finished:
        return Theme.of(context).colorScheme.primary;
    }
  }
}

extension on SessionStatus {
  String getLabel({required String remainingTime}) {
    switch (this) {
      case SessionStatus.sending:
        return t.progressPage.total.title.sending(
          time: remainingTime,
        );
      case SessionStatus.finished:
        return t.general.finished;
      case SessionStatus.finishedWithErrors:
        return t.failures.summary;
      case SessionStatus.canceledBySender:
        return t.progressPage.total.title.canceledSender;
      case SessionStatus.canceledByReceiver:
        return t.progressPage.total.title.canceledReceiver;
      default:
        return '';
    }
  }
}
