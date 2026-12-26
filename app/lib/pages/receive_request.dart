part of 'receive_page.dart';

/// Desktop and phone share the same session-bound prompt and child routes.
Future<void> showReceiveRequest(BuildContext context, ViewProvider<ReceivePageVm> provider, {required bool desktop}) async {
  final ref = context.ref;
  final initialVm = ref.read(provider);
  var resolved = false;
  var messageActionPending = false;
  var changingFolder = false;
  Future<void>? dismissed;
  Widget? lastRequest;
  Widget request(BuildContext context) {
    final route = ModalRoute.of<void>(context)!;
    final navigator = route.navigator;
    dismissed ??= route.completed;
    ReceivePageVm? renderedVm;

    bool owns(ReceivePageVm vm) =>
        context.mounted &&
        !resolved &&
        initialVm.isCurrentRequest &&
        _ownsReceiveRoute(context, route, vm, () => ref.read(provider), resolved: resolved);

    void accept(ReceivePageVm vm) {
      if (changingFolder || !owns(vm)) return;
      final accepted = vm.tryAccept(
        ref.read(selectedReceivingFilesProvider),
        beforeAccept: () {
          resolved = true;
          _dismissReceiveRoute(route, navigator);
        },
      );
      if (!accepted && owns(vm) && vm.status == SessionStatus.waiting) {
        context.showSnackBar(t.sendTab.selectFiles);
      }
    }

    void dismiss(ReceivePageVm vm) {
      if (!owns(vm)) return;
      final status = vm.currentStatus;
      if (status != SessionStatus.waiting && status != SessionStatus.canceledBySender && status != SessionStatus.finishedWithErrors) return;
      resolved = true;
      try {
        if (status == SessionStatus.waiting) {
          vm.onDecline();
        } else {
          vm.onClose();
        }
      } finally {
        _dismissReceiveRoute(route, navigator);
      }
    }

    Future<void> messageAction(ReceivePageVm vm, {required bool openLink}) async {
      final message = vm.message;
      if (!owns(vm) || message == null || vm.status != SessionStatus.waiting || messageActionPending) return;
      messageActionPending = true;
      var succeeded = false;
      try {
        if (openLink) {
          succeeded = vm.link != null && await launchUrl(vm.link!, mode: LaunchMode.externalApplication);
        } else {
          await Clipboard.setData(ClipboardData(text: message));
          succeeded = true;
        }
      } on PlatformException {
        succeeded = false;
      } finally {
        messageActionPending = false;
      }
      if (!context.mounted || !owns(vm)) return;
      if (!succeeded) {
        context.showSnackBar(openLink ? t.failures.openLink : t.failures.copy);
        return;
      }
      if (!openLink && desktop) context.showSnackBar(t.general.copiedToClipboard);
      accept(vm);
    }

    final content = Consumer(
      builder: (context, ref) {
        // Respond immediately, but don't paint a cleared or replacement session on the way out.
        if (resolved && lastRequest != null) return lastRequest!;
        final vm = ref.watch(provider);
        final id = initialVm.sessionId;
        if (id != null && (!initialVm.isCurrentRequest || !vm.isCurrentRequest || vm.sessionId != id || vm.status == null)) {
          resolved = true;
          retireReceivePrompt(context, id);
          return lastRequest ?? const SizedBox.shrink();
        }
        renderedVm = vm;
        final selected = ref.watch(selectedReceivingFilesProvider);
        return lastRequest = StatefulBuilder(
          builder: (context, setState) => _ReceiveRequest(
            vm: vm,
            selected: selected,
            canAct: () => !changingFolder && owns(vm),
            changingFolder: changingFolder,
            onRestore: () async {
              final restore = vm.restoreDefaultFolder;
              if (!owns(vm) || changingFolder || restore == null || vm.currentStatus != SessionStatus.waiting) return;
              setState(() => changingFolder = true);
              try {
                await restore();
              } finally {
                changingFolder = false;
                if (context.mounted && !resolved) setState(() {});
              }
            },
            onAccept: () => accept(vm),
            onDismiss: () => dismiss(vm),
            onCopy: () => messageAction(vm, openLink: false),
            onOpen: () => messageAction(vm, openLink: true),
            desktop: desktop,
          ),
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
            // Escape, like system Back, dismisses only this route. Settlement
            // below consults the exact authority, including an unpainted terminal.
            if (!resolved && context.mounted && route.isCurrent && identical(ModalRoute.of(context), route)) {
              _dismissReceiveRoute(route, navigator);
            }
            return KeyEventResult.handled;
          }
          if (node.hasPrimaryFocus &&
              event is KeyDownEvent &&
              (event.logicalKey == LogicalKeyboardKey.enter || event.logicalKey == LogicalKeyboardKey.numpadEnter) &&
              HardwareKeyboard.instance.logicalKeysPressed.length == 1) {
            if (renderedVm case final vm?) accept(vm);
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
      if (initialVm.isCurrentRequest && vm.isCurrentRequest && vm.sessionId == initialVm.sessionId) {
        final status = vm.currentStatus;
        if (status == SessionStatus.waiting) vm.onDecline();
        if (status == SessionStatus.canceledBySender || status == SessionStatus.finishedWithErrors) vm.onClose();
      }
    }
  } finally {
    await dismissed;
    ref.dispose(provider);
  }
}

class _ReceiveRequest extends StatelessWidget {
  const _ReceiveRequest({
    required this.vm,
    required this.selected,
    required this.canAct,
    required this.onAccept,
    required this.changingFolder,
    required this.onRestore,
    required this.onDismiss,
    required this.onCopy,
    required this.onOpen,
    required this.desktop,
  });
  final bool desktop;

  final ReceivePageVm vm;
  final Map<String, String> selected;
  final bool Function() canAct;
  final VoidCallback onAccept;
  final bool changingFolder;
  final VoidCallback onRestore;
  final VoidCallback onDismiss;
  final VoidCallback onCopy;
  final VoidCallback onOpen;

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
    final failure = failed ? TransferIssue.identify(vm.terminalError, fallback: TransferIssue.receive).feedback : null;
    final title = failure != null
        ? failure.title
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
      titleAlignment: ListTileTitleAlignment.center,
      contentPadding: EdgeInsets.zero,
      horizontalTitleGap: 12,
      leading: TransferTileSlot(
        child: Center(child: DeviceAvatar(device: device)),
      ),
      title: Text(ReceivedContent.displayName(nickname ?? device.alias), maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: !vm.showSenderInfo
          ? Text(t.safety.unverified)
          : device.deviceModel == null
          ? null
          : Text(ReceivedContent.displayName(device.deviceModel!), maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: vm.showSenderInfo && device.https
          ? TransferTileSlot(
              child: IconButton(
                tooltip: t.verifyPage.title,
                icon: const Icon(Symbols.verified_user_rounded),
                onPressed: () {
                  if (!canAct()) return;
                  final fingerprint = CombinedFingerprint.load(context, device.fingerprint);
                  unawaited(pushReceiveDetail(context, vm.sessionId, () => VerifyPage(fingerprint: fingerprint)));
                },
              ),
            )
          : null,
    );
    void showOptions() {
      if (canAct() && vm.status == SessionStatus.waiting) {
        unawaited(pushReceiveDetail(context, vm.sessionId, () => ReceiveOptionsPage(vm)));
      }
    }

    final options = Row(
      children: [
        Expanded(
          child: Text(
            '${t.sendTab.mobile.selected(n: selected.length)} · ${total.asReadableFileSize}',
            style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary),
          ),
        ),
        TransferTileSlot(
          child: IconButton(
            tooltip: t.receiveOptionsPage.title,
            icon: const Icon(Symbols.tune_rounded),
            onPressed: showOptions,
          ),
        ),
      ],
    );

    Widget fileRow(BuildContext context, int index) {
      final file = vm.files[index];
      final name = selected[file.id] ?? file.fileName;
      final review = ReceivedContent.needsReview(name, file.fileType);
      return CheckboxListTile(
        shape: transferTileShape,
        contentPadding: EdgeInsets.zero,
        horizontalTitleGap: 12,
        materialTapTargetSize: MaterialTapTargetSize.padded,
        title: TransferFileName(name),
        subtitle: Text(
          review ? '${t.safety.review} · ${file.size.asReadableFileSize}' : transferFileDetails(name, file.size.asReadableFileSize),
          maxLines: review ? 2 : 1,
          overflow: TextOverflow.ellipsis,
        ),
        secondary: TransferTileSlot(child: Icon(review ? Symbols.warning_rounded : file.fileType.icon)),
        value: selected.containsKey(file.id),
        onChanged: (checked) {
          if (!canAct() || vm.status != SessionStatus.waiting) return;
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
                      if (failure != null)
                        SliverToBoxAdapter(
                          child: Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text(failure.hint)),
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
              FilledButton.tonal(onPressed: onDismiss, child: Text(t.general.close))
            else if (message != null)
              OverflowBar(
                alignment: MainAxisAlignment.end,
                overflowSpacing: 8,
                spacing: 8,
                children: [
                  TextButton(onPressed: onAccept, child: Text(t.general.close)),
                  FilledButton.tonalIcon(
                    onPressed: onCopy,
                    icon: const Icon(Symbols.content_copy_rounded),
                    label: Text(t.general.copy),
                  ),
                  if (vm.isLink)
                    FilledButton.icon(
                      onPressed: onOpen,
                      icon: const Icon(Symbols.open_in_new_rounded),
                      label: Text(t.general.open),
                    ),
                ],
              )
            else if (desktop)
              LayoutBuilder(
                builder: (context, bounds) => Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (vm.destinationDirectory case final destination?) ...[
                      Expanded(
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: _ReceiveDestination(
                            path: destination,
                            changing: changingFolder,
                            onOptions: showOptions,
                            onRestore: vm.restoreDefaultFolder == null ? null : onRestore,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        // Reserve room for the folder icon, its label and the gap before the actions.
                        maxWidth: vm.destinationDirectory == null
                            ? bounds.maxWidth
                            : (bounds.maxWidth - 2 * kMinInteractiveDimension - 24).clamp(0.0, bounds.maxWidth),
                      ),
                      child: OverflowBar(
                        overflowAlignment: OverflowBarAlignment.end,
                        overflowSpacing: 8,
                        spacing: 12,
                        children: [
                          TextButton(onPressed: onDismiss, child: Text(t.general.decline)),
                          FilledButton.icon(
                            onPressed: changingFolder || selected.isEmpty || vm.status != SessionStatus.waiting ? null : onAccept,
                            icon: const Icon(Symbols.download_rounded),
                            label: Text(t.general.accept),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            else
              Row(
                children: [
                  Expanded(
                    child: FilledButton.tonal(onPressed: onDismiss, child: Text(t.general.decline)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: changingFolder || selected.isEmpty || vm.status != SessionStatus.waiting ? null : onAccept,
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

class _ReceiveDestination extends StatelessWidget {
  const _ReceiveDestination({required this.path, required this.changing, required this.onOptions, required this.onRestore});

  final String path;
  final bool changing;
  final VoidCallback onOptions;
  final VoidCallback? onRestore;

  @override
  Widget build(BuildContext context) {
    final fullPath = destinationLabel(path);
    final name = p.basename(path);
    Widget button(VoidCallback open) => Tooltip(
      message: fullPath,
      child: TextButton.icon(
        style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 12)),
        onPressed: changing ? null : open,
        icon: SizedBox.square(
          dimension: 24,
          child: LoadingContent.action(
            busy: changing,
            semanticsLabel: t.sendTab.restoreFolder,
            content: const Icon(Symbols.folder_open_rounded),
          ),
        ),
        label: Text(name.isEmpty ? fullPath : name, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    );
    if (onRestore == null) return button(onOptions);
    return MenuAnchor(
      animated: !KazeMotion.reduced(context),
      reservedPadding: const EdgeInsets.all(16),
      builder: (context, controller, _) => button(controller.isOpen ? controller.close : () => controller.open()),
      menuChildren: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(fullPath, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ),
        MenuItemButton(
          onPressed: changing ? null : onRestore,
          leadingIcon: const Icon(Symbols.undo_rounded),
          child: Text(t.sendTab.restoreFolder),
        ),
      ],
    );
  }
}
