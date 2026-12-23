part of 'mobile_transfer.dart';

Future<void> _sendBatch(
  BuildContext context,
  List<CrossFile> files,
  List<Device> targets, {
  ValueChanged<String>? onCreated,
  ValueChanged<String>? onDelivered,
}) async {
  final sender = context.notifier(sendProvider);
  final snapshot = List<CrossFile>.unmodifiable(files);
  final delivered = <String>{};
  final pending = targets.iterator;
  Future<void> sendNext() async {
    while (pending.moveNext()) {
      final target = pending.current;
      await sender.startSession(
        target: target,
        files: snapshot,
        background: true,
        onSessionCreated: onCreated,
        onDelivered: (id) {
          delivered.add(id);
          onDelivered?.call(id);
        },
      );
    }
  }

  try {
    await Future.wait(List.generate(math.min(targets.length, 4), (_) => sendNext()));
    if (context.mounted && onCreated == null && delivered.length == targets.length && identical(context.read(selectedSendingFilesProvider), files)) {
      context.redux(selectedSendingFilesProvider).dispatch(ClearSelectionAction());
    }
  } on Exception {
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.general.error)));
  }
}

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
    if (_sending || files.isEmpty || _targets.value.isEmpty) return;
    setState(() {
      _sending = true;
      _canceled = false;
      _sessions.clear();
      _delivered.clear();
      _targetCount = _targets.value.length;
    });
    await _sendBatch(context, files, _targets.value, onCreated: _sessions.add, onDelivered: _delivered.add);
    if (mounted) setState(() => _sending = false);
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
    final previewHeight = MediaQuery.sizeOf(context).height * .30;
    final selected = [
      for (final (index, file) in widget.files.indexed)
        if (!_excluded.contains(index)) file,
    ];
    if (!_returning && _accepted(sessions)) {
      _returning = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _returnWhenReady());
    }
    // Fast transfers can be removed from the provider before the sheet has left the screen.
    final progress = _progress;
    if (_returning && _delivered.length == _targetCount && progress != null) return progress;
    final heading = TransferSectionHeader(title: t.sendTab.selection.pending, detail: _summary(selected), actions: const []);
    final devices = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_sessions.isNotEmpty) _ActiveTransfers(sessions: sessions.values, ids: _sessions, onCancel: () => _canceled = true),
        if (!_sending) _DeviceChoices(vm: vm, targets: _targets),
      ],
    );
    final actions = _sending ? null : _SendActions(vm: vm, targets: _targets, files: selected, onSend: () => _send(selected));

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

    final panel = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: LayoutBuilder(
        builder: (context, bounds) {
          if (CompactTransferColumns.fits(context, bounds.maxWidth)) {
            final scale = math.max(1.0, MediaQuery.textScalerOf(context).scale(16) / 16);
            final height = math.max(_recipientHeight(context) + _fileRowHeight, kMinInteractiveDimension + widget.files.length * _fileRowHeight);
            return ConstrainedBox(
              constraints: BoxConstraints(maxHeight: height * scale),
              child: CompactTransferColumns(
                start: fileList(withHeading: !_sending),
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
                          if (!_sending) heading,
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
              if (actions != null) ...[const SizedBox(height: 12), actions],
            ],
          );
        },
      ),
    );
    _progress = _sending ? panel : null;
    return panel;
  }
}

class _ActiveTransfers extends StatelessWidget {
  const _ActiveTransfers({required this.sessions, this.ids, this.onCancel});
  final Iterable<SendSessionState> sessions;
  final Set<String>? ids;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final session in sessions)
          if (session.background && (ids == null || ids!.contains(session.sessionId)))
            TransferSummary(key: ValueKey(session.sessionId), send: session, onCancel: onCancel),
      ],
    );
  }
}
