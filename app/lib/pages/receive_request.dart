part of 'receive_page.dart';

/// Use the same route name on both hosts so cancellation can close verification and file options.
Future<void> showReceiveRequest(BuildContext context, ViewProvider<ReceivePageVm> provider, {required bool desktop}) async {
  final ref = context.ref;
  var resolved = false;
  Future<void>? dismissed;
  Widget? lastRequest;
  Widget request(BuildContext context) {
    dismissed ??= ModalRoute.of<void>(context)?.completed;
    void accept() {
      if (resolved || ModalRoute.isCurrentOf(context) != true) return;
      final vm = ref.read(provider);
      final accepted = vm.tryAccept(
        ref.read(selectedReceivingFilesProvider),
        beforeAccept: () {
          resolved = true;
          Navigator.pop(context);
        },
      );
      if (!accepted && vm.status == SessionStatus.waiting && vm.isCurrentRequest) {
        context.showSnackBar(t.sendTab.selectFiles);
      }
    }

    final content = Consumer(
      builder: (context, ref) {
        // Respond immediately, but don't paint a cleared or replacement session on the way out.
        if (resolved && lastRequest != null) return lastRequest!;
        return lastRequest = _ReceiveRequest(
          vm: ref.watch(provider),
          selected: ref.watch(selectedReceivingFilesProvider),
          onAccept: accept,
          desktop: desktop,
        );
      },
    );
    if (!desktop) return content;
    return Dialog(
      constraints: const BoxConstraints(maxWidth: 520),
      child: Focus(
        autofocus: true,
        onKeyEvent: (node, event) {
          if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.escape) {
            Navigator.pop(context);
            return KeyEventResult.handled;
          }
          if (node.hasPrimaryFocus &&
              event is KeyDownEvent &&
              (event.logicalKey == LogicalKeyboardKey.enter || event.logicalKey == LogicalKeyboardKey.numpadEnter) &&
              HardwareKeyboard.instance.logicalKeysPressed.length == 1) {
            accept();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: content,
      ),
    );
  }

  final route = RouteSettings(name: '$ReceivePage');
  try {
    if (desktop) {
      await showDialog<void>(
        context: context,
        routeSettings: route,
        barrierDismissible: false,
        animationStyle: KazeMotion.modal(context),
        builder: request,
      );
    } else {
      await showModalBottomSheet<void>(
        context: context,
        routeSettings: route,
        useSafeArea: true,
        scrollControlDisabledMaxHeightRatio: transferSheetMaxHeightRatio,
        showDragHandle: true,
        sheetAnimationStyle: KazeMotion.modal(context),
        builder: request,
      );
    }
    if (!resolved) {
      resolved = true;
      final vm = ref.read(provider);
      if (vm.status == SessionStatus.waiting) vm.onDecline();
      if (vm.status == SessionStatus.canceledBySender || vm.status == SessionStatus.finishedWithErrors) vm.onClose();
    }
  } finally {
    await dismissed;
    ref.dispose(provider);
  }
}

class _ReceiveRequest extends StatelessWidget {
  const _ReceiveRequest({required this.vm, required this.selected, required this.onAccept, required this.desktop});
  final bool desktop;

  final ReceivePageVm vm;
  final Map<String, String> selected;
  final VoidCallback onAccept;

  @override
  Widget build(BuildContext context) {
    final nickname = vm.showSenderInfo ? context.watch(deviceNicknamesProvider.select((names) => names[vm.sender.fingerprint])) : null;
    final message = vm.message;
    final theme = Theme.of(context);
    final canceled = vm.status == SessionStatus.canceledBySender;
    final failed = vm.status == SessionStatus.finishedWithErrors;
    final terminal = canceled || failed;
    final total = vm.files.where((file) => selected.containsKey(file.id)).fold<int>(0, (sum, file) => sum + file.size);
    final device = vm.sender;
    final title = failed
        ? t.progressPage.total.title.finishedError
        : canceled
        ? t.receivePage.canceled
        : message == null
        ? t.sendTab.mobile.receive
        : vm.isLink
        ? t.sendTab.mobile.link
        : t.sendTab.picker.text;
    final heading = Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: theme.textTheme.titleLarge),
    );
    final sender = ListTile(
      contentPadding: EdgeInsets.zero,
      horizontalTitleGap: 12,
      leading: SizedBox.square(
        dimension: kMinInteractiveDimension,
        child: Center(child: DeviceAvatar(device: device)),
      ),
      title: Text(nickname ?? device.alias, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: device.deviceModel == null || !vm.showSenderInfo ? null : Text(device.deviceModel!, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: vm.showSenderInfo && device.https
          ? IconButton(
              tooltip: t.verifyPage.title,
              icon: const Icon(Symbols.verified_user_rounded),
              onPressed: () => context.push(() => VerifyPage(fingerprint: CombinedFingerprint.load(context, device.fingerprint))),
            )
          : null,
    );
    final options = Row(
      children: [
        Expanded(
          child: Text(
            '${t.sendTab.mobile.selected(n: selected.length)} · ${total.asReadableFileSize}',
            style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary),
          ),
        ),
        IconButton(
          tooltip: t.receiveOptionsPage.title,
          icon: const Icon(Symbols.tune_rounded),
          onPressed: () => pushReceiveOptions(context, vm.sessionId, () => ReceiveOptionsPage(vm)),
        ),
      ],
    );

    Widget fileRow(BuildContext context, int index) {
      final file = vm.files[index];
      final name = selected[file.id] ?? file.fileName;
      return CheckboxListTile(
        shape: transferTileShape,
        contentPadding: EdgeInsets.zero,
        horizontalTitleGap: 12,
        materialTapTargetSize: MaterialTapTargetSize.padded,
        title: TransferFileName(name),
        subtitle: Text(transferFileDetails(name, file.size.asReadableFileSize), maxLines: 1, overflow: TextOverflow.ellipsis),
        secondary: SizedBox.square(dimension: kMinInteractiveDimension, child: Icon(file.fileType.icon)),
        value: selected.containsKey(file.id),
        onChanged: (checked) {
          if (!vm.isCurrentRequest) return;
          final selection = context.notifier(selectedReceivingFilesProvider);
          if (checked == true) {
            selection.select(file);
          } else {
            selection.unselect(file.id);
          }
        },
      );
    }

    return SafeArea(
      top: false,
      minimum: desktop ? const EdgeInsets.all(24) : const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .78),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Flexible(
              child: LayoutBuilder(
                builder: (context, bounds) {
                  final paired = !desktop && !terminal && CompactTransferColumns.fits(context, bounds.maxWidth);
                  final content = CustomScrollView(
                    primary: false,
                    shrinkWrap: true,
                    slivers: [
                      if (!paired) SliverList.list(children: [heading, sender]),
                      if (failed && vm.terminalError != null)
                        SliverToBoxAdapter(
                          child: Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text(vm.terminalError!)),
                        ),
                      if (!terminal)
                        if (message != null)
                          SliverToBoxAdapter(
                            child: Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: SelectableText(message)),
                          )
                        else ...[
                          SliverToBoxAdapter(child: options),
                          SliverList.builder(itemCount: vm.files.length, itemBuilder: fileRow),
                        ],
                    ],
                  );
                  if (!paired) return content;
                  return CompactTransferColumns(
                    start: content,
                    end: SingleChildScrollView(
                      primary: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TransferSectionHeader(title: title, actions: const []),
                          sender,
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            if (terminal)
              FilledButton.tonal(onPressed: () => Navigator.pop(context), child: Text(t.general.close))
            else if (message != null)
              OverflowBar(
                alignment: MainAxisAlignment.end,
                spacing: 8,
                children: [
                  TextButton(onPressed: onAccept, child: Text(t.general.close)),
                  FilledButton.tonalIcon(
                    onPressed: () async {
                      try {
                        await Clipboard.setData(ClipboardData(text: message));
                      } on PlatformException {
                        if (context.mounted) context.showSnackBar(t.general.error);
                        return;
                      }
                      if (!context.mounted) return;
                      if (desktop) context.showSnackBar(t.general.copiedToClipboard);
                      onAccept();
                    },
                    icon: const Icon(Symbols.content_copy_rounded),
                    label: Text(t.general.copy),
                  ),
                  if (vm.isLink)
                    FilledButton.icon(
                      onPressed: () async {
                        try {
                          final opened = await launchUrl(Uri.parse(message), mode: LaunchMode.externalApplication);
                          if (!context.mounted) return;
                          if (opened) {
                            onAccept();
                          } else {
                            context.showSnackBar(t.general.error);
                          }
                        } on PlatformException {
                          if (context.mounted) context.showSnackBar(t.general.error);
                        }
                      },
                      icon: const Icon(Symbols.open_in_new_rounded),
                      label: Text(t.general.open),
                    ),
                ],
              )
            else if (desktop)
              OverflowBar(
                alignment: MainAxisAlignment.end,
                spacing: 12,
                children: [
                  TextButton(onPressed: () => Navigator.pop(context), child: Text(t.general.decline)),
                  FilledButton.icon(
                    onPressed: selected.isEmpty || vm.status != SessionStatus.waiting ? null : onAccept,
                    icon: const Icon(Symbols.download_rounded),
                    label: Text(t.general.accept),
                  ),
                ],
              )
            else
              Row(
                children: [
                  Expanded(
                    child: FilledButton.tonal(onPressed: () => Navigator.pop(context), child: Text(t.general.decline)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: selected.isEmpty || vm.status != SessionStatus.waiting ? null : onAccept,
                      icon: const Icon(Symbols.download_rounded),
                      label: Text(t.general.accept),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
