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
    ForegroundService.returnToSource();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(sendTabVmProvider);
    final sessions = context.watch(sendProvider);
    final selected = [
      for (final (index, file) in widget.files.indexed)
        if (!_excluded.contains(index)) file,
    ];
    if (!_returning && _accepted(sessions)) {
      _returning = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _returnWhenReady());
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TransferSectionHeader(title: t.sendTab.selection.pending, detail: _summary(selected), actions: const []),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .30),
            child: ListView.builder(
              shrinkWrap: true,
              primary: false,
              itemCount: widget.files.length,
              itemBuilder: (context, i) {
                final file = widget.files[i];
                return _SelectionRow(
                  key: ValueKey('shared-file-$i'),
                  file: file,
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
            ),
          ),
          const SizedBox(height: 12),
          if (_sessions.isNotEmpty) _ActiveTransfers(ids: _sessions, onCancel: () => _canceled = true),
          if (!_sending) ...[
            _DeviceChoices(vm: vm, targets: _targets),
            const SizedBox(height: 12),
            _SendActions(vm: vm, targets: _targets, files: selected, onSend: () => _send(selected)),
          ],
        ],
      ),
    );
  }
}

class _ActiveTransfers extends StatelessWidget {
  const _ActiveTransfers({this.ids, this.onCancel});
  final Set<String>? ids;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final sessions = context.watch(sendProvider).values;
    return Column(
      children: [
        for (final session in sessions)
          if (session.background && (ids == null || ids!.contains(session.sessionId))) _row(context, session),
      ],
    );
  }

  Widget _row(BuildContext context, SendSessionState session) {
    final id = session.sessionId;
    final active = session.status == SessionStatus.waiting || session.status == SessionStatus.sending;
    final title = t.progressPage.total.title;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(session.target.deviceType.icon),
      title: Text(session.target.alias, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: session.status == SessionStatus.sending
          ? Consumer(
              builder: (context, ref) {
                final progress = ref.watch(fileTransferProvider);
                final files = session.files.values.where((f) => f.token != null);
                final total = files.fold<int>(0, (sum, f) => sum + f.file.size);
                final bytes = files.fold<double>(0, (sum, f) => sum + f.file.size * progress.getProgress(sessionId: id, fileId: f.file.id));
                return LinearProgressIndicator(value: total == 0 ? null : (bytes / total).clamp(0, 1));
              },
            )
          : Text(switch (session.status) {
              SessionStatus.waiting => t.sendPage.waiting,
              SessionStatus.recipientBusy => t.sendPage.busy,
              SessionStatus.declined => t.sendPage.rejected,
              SessionStatus.tooManyAttempts => t.sendPage.tooManyAttempts,
              SessionStatus.canceledByReceiver => title.canceledReceiver,
              SessionStatus.canceledBySender => title.canceledSender,
              SessionStatus.finished => t.general.finished,
              _ => title.finishedError,
            }),
      trailing: TextButton(
        onPressed: () {
          onCancel?.call();
          if (active) {
            context.notifier(sendProvider).cancelSession(id);
          } else {
            context.notifier(sendProvider).closeSession(id);
          }
        },
        child: Text(active ? t.general.cancel : t.general.done),
      ),
    );
  }
}
