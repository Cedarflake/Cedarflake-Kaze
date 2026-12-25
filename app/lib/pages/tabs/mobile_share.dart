part of 'mobile_transfer.dart';

class _SharePanel extends StatefulWidget {
  const _SharePanel({required this.files});
  final List<CrossFile> files;

  @override
  State<_SharePanel> createState() => _SharePanelState();
}

class _SharePanelState extends State<_SharePanel> {
  final _targets = _Recipients();
  final _excluded = <int>{};
  final _sessions = <String>{};
  final _delivered = <String>{};
  int _targetCount = 0;
  bool _sending = false;
  bool _returning = false;
  bool _canceled = false;
  Widget? _progress;

  @override
  void dispose() {
    _targets.dispose();
    super.dispose();
  }

  Future<void> _send(List<CrossFile> files) async {
    _targets.syncRemembered(context.read(desktopRecipientProvider), context.read(sendTabVmProvider).nearbyDevices);
    if (_sending || files.isEmpty || _targets.value.isEmpty) return;
    final targets = List<Device>.unmodifiable(_targets.value);
    setState(() {
      _sending = true;
      _canceled = false;
      _sessions.clear();
      _delivered.clear();
      _targetCount = targets.length;
    });
    final android = Theme.of(context).platform == TargetPlatform.android;
    if (android && !await AndroidShare.beginSend()) {
      if (mounted) {
        setState(() => _sending = false);
        context.showSnackBar(t.general.error);
      }
      return;
    }
    if (!mounted || !identical(context.read(homePageControllerProvider).sharedFiles, widget.files)) {
      if (android) await AndroidShare.endSend();
      return;
    }
    // The Android Activity and its URI grants must finish moving to the
    // workspace before upload starts. Keep the selected files and recipient
    // identities unchanged across the host switch.
    if (android && !await AndroidShare.promoteToHome()) {
      await AndroidShare.endSend();
      if (mounted) {
        setState(() => _sending = false);
        context.showSnackBar(t.general.error);
      }
      return;
    }
    if (!mounted || !identical(context.read(homePageControllerProvider).sharedFiles, widget.files)) {
      if (android) await AndroidShare.endSend();
      return;
    }
    try {
      context.notifier(sendProvider).archiveCompletedSessions();
      await sendBatch(
        context,
        files,
        targets,
        background: !android,
        onCreated: _sessions.add,
        onDelivered: _delivered.add,
      );
    } finally {
      if (android && _sessions.isEmpty) await AndroidShare.endSend();
      if (mounted) setState(() => _sending = false);
    }
  }

  bool _accepted(Map<String, SendSessionState> sessions) =>
      !_canceled &&
      _sessions.isNotEmpty &&
      _sessions.length == _targetCount &&
      _sessions.every((id) => _delivered.contains(id) || sessions[id]?.status == SessionStatus.sending);

  Future<void> _returnWhenReady() async {
    final serviceRunning = await ForegroundService.settleStart();
    if (!mounted || ModalRoute.isCurrentOf(context) != true || !identical(context.read(homePageControllerProvider).sharedFiles, widget.files)) return;
    final sessions = context.read(sendProvider);
    if (!_accepted(sessions) || (!serviceRunning && _sessions.any(sessions.containsKey)) || Navigator.of(context, rootNavigator: true).canPop()) {
      _returning = false;
      return;
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(sendTabVmProvider);
    final sessions = context.watch(sendProvider);
    context.watch(desktopRecipientProvider);
    if (!_sending && !_returning && _sessions.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _sending || _returning || _sessions.isNotEmpty) return;
        _targets.syncRemembered(context.read(desktopRecipientProvider), context.read(sendTabVmProvider).nearbyDevices);
      });
    }
    final android = Theme.of(context).platform == TargetPlatform.android;
    if (android && !_returning && _sessions.isNotEmpty && ModalRoute.isCurrentOf(context) == true) {
      _returning = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !identical(context.read(homePageControllerProvider).sharedFiles, widget.files)) return;
        if (ModalRoute.isCurrentOf(context) == true) {
          Navigator.pop(context, true);
        } else {
          _returning = false;
        }
      });
    } else if (!android && !_returning && _accepted(sessions)) {
      _returning = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _returnWhenReady());
    }
    // Fast transfers can be removed from the provider before the sheet has left the screen.
    final transfers = [for (final id in _sessions) ?sessions[id]];
    if (transfers.isNotEmpty) {
      return _progress = _ShareTransfers(sessions: transfers, onCancel: () => _canceled = true);
    }
    final progress = _progress;
    if ((_sending || _returning) && progress != null) return progress;
    _progress = null;
    final previewHeight = MediaQuery.sizeOf(context).height * .30;
    final selected = [
      for (final (index, file) in widget.files.indexed)
        if (!_excluded.contains(index)) file,
    ];
    final heading = TransferSectionHeader(title: t.sendTab.selection.pending, detail: _summary(selected), actions: const []);
    final devices = _DeviceChoices(vm: vm, targets: _targets);
    final actions = _SendActions(vm: vm, targets: _targets, files: selected, onSend: _sending ? null : () => _send(selected));

    Widget fileList({bool withHeading = false, bool shrinkWrap = false}) => ListView.builder(
      key: const PageStorageKey('shared-file-list'),
      shrinkWrap: shrinkWrap,
      scrollCacheExtent: const ScrollCacheExtent.pixels(80),
      primary: false,
      itemCount: widget.files.length + (withHeading ? 1 : 0),
      itemBuilder: (context, index) {
        if (withHeading && index == 0) return heading;
        final i = withHeading ? index - 1 : index;
        return _SelectionRow(
          key: ValueKey('shared-file-$i'),
          file: widget.files[i],
          checked: !_excluded.contains(i),
          onChanged: _sending
              ? null
              : (checked) => setState(() {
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
