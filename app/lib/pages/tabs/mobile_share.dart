part of 'mobile_transfer.dart';

class _SharePanel extends StatefulWidget {
  const _SharePanel({required this.files, required this.incomplete});
  final bool incomplete;
  final List<CrossFile> files;

  @override
  State<_SharePanel> createState() => _SharePanelState();
}

class _SharePanelState extends State<_SharePanel> {
  final _targets = _Recipients();
  final _excluded = <int>{};
  List<CrossFile>? _checkedFiles;
  ShareTransferAttempt? _observedAttempt;
  SharePresentation? _observedPresentation;
  Widget? _progress;
  bool _failed = false;

  ShareTransferAttempt get _attempt => _observedAttempt!;
  SharePresentation get _presentation => _observedPresentation!;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _bindAttempt();
  }

  @override
  void didUpdateWidget(covariant _SharePanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.files, widget.files)) _bindAttempt();
  }

  void _bindAttempt() {
    final next = context.read(shareTransferCoordinatorProvider).forDraft(widget.files);
    if (identical(next, _observedAttempt)) return;
    _detachAttempt();
    _excluded.clear();
    _checkedFiles = null;
    _failed = false;
    _progress = null;
    _observedAttempt = next;
    _observedPresentation = next.attachPresentation(onChanged: _attemptChanged);
  }

  void _detachAttempt() {
    final attempt = _observedAttempt;
    if (attempt == null) return;
    attempt.detachPresentation(_presentation);
    _observedAttempt = null;
    _observedPresentation = null;
  }

  void _attemptChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _detachAttempt();
    _targets.dispose();
    super.dispose();
  }

  Future<void> _send(List<CrossFile> files, List<Device> presented) async {
    final activePeers = _targets.value.selection.recheck(presented, context.read(sendTabVmProvider).nearbyDevices);
    if (activePeers.isEmpty) return;
    if (_failed) setState(() => _failed = false);
    final attempt = _attempt;
    final presentation = _presentation;
    bool active() => mounted && identical(_observedPresentation, presentation);
    final result = await attempt.send(
      files,
      activePeers,
      android: Theme.of(context).platform == TargetPlatform.android,
      presentationActive: active,
    );
    if (result == ShareSendResult.failed && active() && attempt.isCurrentDraft) setState(() => _failed = true);
  }

  void _applyReturn(ShareTransferAttempt attempt, SharePresentation presentation, ShareReturnClaim claim, ShareReturnEffect effect) {
    if (effect == ShareReturnEffect.none) return;
    if (!mounted ||
        !identical(_observedAttempt, attempt) ||
        !identical(_observedPresentation, presentation) ||
        ModalRoute.isCurrentOf(context) != true) {
      attempt.releaseReturn(claim);
      return;
    }
    if (!attempt.consumeReturn(claim, effect)) return;
    // Completion can win while a cancel confirmation owns the last history entry.
    TransferSteps.discardSteps(context);
    if (effect == ShareReturnEffect.promoted) {
      Navigator.pop(context, true);
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(sendTabVmProvider);
    final sessions = context.watch(sendProvider);
    context.watch(desktopRecipientProvider);
    if (!_attempt.sending && !_attempt.returning && _attempt.sessionIds.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _attempt.sending || _attempt.returning || _attempt.sessionIds.isNotEmpty) return;
        _targets.syncLive(context.read(desktopRecipientProvider), context.read(sendTabVmProvider));
      });
    }
    final android = Theme.of(context).platform == TargetPlatform.android;
    final presentation = _presentation;
    final request = _attempt.claimReturn(presentation: presentation, android: android, routeCurrent: ModalRoute.isCurrentOf(context) == true);
    if (request != null) {
      final attempt = _attempt;
      bool active() => mounted && identical(_observedAttempt, attempt) && identical(_observedPresentation, presentation);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final effect = attempt.resolveReturn(
          request,
          presentationActive: active,
          routeCurrent: () => active() && ModalRoute.isCurrentOf(context) == true,
          rootCanPop: () => active() && Navigator.of(context, rootNavigator: true).canPop(),
        );
        if (effect is Future<ShareReturnEffect>) {
          unawaited(effect.then((result) => _applyReturn(attempt, presentation, request, result)));
        } else {
          _applyReturn(attempt, presentation, request, effect);
        }
      });
    }
    // Fast transfers can be removed from the provider before the sheet has left the screen.
    final transfers = [for (final id in _attempt.sessionIds) ?sessions[id]];
    if (transfers.isNotEmpty) {
      return _progress = _ShareTransfers(sessions: transfers, onCancel: _attempt.markCanceled);
    }
    final progress = _progress;
    if ((_attempt.sending || _attempt.returning) && progress != null) return progress;
    _progress = null;
    final previewHeight = MediaQuery.sizeOf(context).height * .30;
    final selected = _checkedFiles ??= [
      for (final (index, file) in widget.files.indexed)
        if (!_excluded.contains(index)) file,
    ];
    final heading = TransferSectionHeader(title: t.sendTab.selection.pending, detail: transferSelectionSummary(selected), actions: const []);
    final warning = widget.incomplete && !_failed ? TransferNotice(message: t.sendTab.shareFailed) : null;
    final devices = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _DeviceChoices(vm: vm, targets: _targets, enabled: !_attempt.sending),
        if (_failed) TransferNotice(message: t.failures.share),
      ],
    );
    final actions = _SendActions(
      vm: vm,
      targets: _targets,
      files: selected,
      onSend: _attempt.sending ? null : (presented) => _send(selected, presented),
    );

    Widget fileList({bool withHeading = false, bool shrinkWrap = false}) => ListView.builder(
      key: const PageStorageKey('shared-file-list'),
      shrinkWrap: shrinkWrap,
      scrollCacheExtent: const ScrollCacheExtent.pixels(80),
      primary: false,
      itemCount: widget.files.length + (withHeading ? 1 : 0),
      itemBuilder: (context, index) {
        if (withHeading && index == 0) return Column(mainAxisSize: MainAxisSize.min, children: [heading, ?warning]);
        final i = withHeading ? index - 1 : index;
        return TransferFileTile.share(
          key: ValueKey('shared-file-$i'),
          file: widget.files[i],
          checked: !_excluded.contains(i),
          onChanged: _attempt.sending
              ? null
              : (checked) => setState(() {
                  _checkedFiles = null;
                  if (checked == true) {
                    _excluded.remove(i);
                  } else {
                    _excluded.add(i);
                  }
                }),
        );
      },
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: LayoutBuilder(
        builder: (context, bounds) {
          if (CompactTransferColumns.fits(context, bounds.maxWidth)) {
            final scale = math.max(1.0, MediaQuery.textScalerOf(context).scale(16) / 16);
            final height = math.max(_recipientHeight(context) + _fileRowHeight, kMinInteractiveDimension + widget.files.length * _fileRowHeight);
            return ConstrainedBox(
              constraints: BoxConstraints(maxHeight: height * scale),
              child: CompactTransferColumns(
                start: fileList(withHeading: true),
                end: _RecipientColumn(devices: devices, actions: actions),
              ),
            );
          }
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: LayoutBuilder(
                  builder: (context, bounds) {
                    final available = bounds.maxHeight - _recipientHeight(context) - kMinInteractiveDimension - 16;
                    final maxListHeight = math.min(previewHeight, math.max(_fileRowHeight, available));
                    return SingleChildScrollView(
                      reverse: true,
                      primary: false,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          heading,
                          const SizedBox(height: 8),
                          ConstrainedBox(
                            constraints: BoxConstraints(maxHeight: maxListHeight),
                            child: fileList(shrinkWrap: widget.files.length * defaultThumbnailSize < maxListHeight),
                          ),
                          const SizedBox(height: 8),
                          ?warning,
                          devices,
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              actions,
            ],
          );
        },
      ),
    );
  }
}

class _ShareTransfers extends StatelessWidget {
  const _ShareTransfers({required this.sessions, required this.onCancel});
  final List<SendSessionState> sessions;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: LayoutBuilder(
        builder: (context, bounds) {
          final paired = sessions.length == 1 && CompactTransferColumns.fits(context, bounds.maxWidth);
          final terminal = sessions.length == 1 && canDismissSend(sessions.single) ? sessions.single : null;
          final completion = terminal == null ? null : TransferCompletionButton(send: terminal);
          final list = CustomScrollView(
            primary: false,
            shrinkWrap: !paired,
            scrollCacheExtent: const ScrollCacheExtent.pixels(80),
            slivers: [
              for (final session in sessions)
                TransferSection(
                  key: ValueKey(session.sessionId),
                  send: session,
                  showSummary: !paired,
                  completionPlacement: completion == null ? TransferCompletionPlacement.sectionEnd : TransferCompletionPlacement.external,
                  onCancel: onCancel,
                ),
            ],
          );
          if (!paired) {
            if (completion == null) return list;
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(child: list),
                const SizedBox(height: 12),
                completion,
              ],
            );
          }
          return CompactTransferColumns(
            start: list,
            end: _RecipientColumn(
              devices: TransferSummary(send: sessions.single, showCompletionAction: completion == null, onCancel: onCancel),
              actions: completion,
            ),
          );
        },
      ),
    );
  }
}
