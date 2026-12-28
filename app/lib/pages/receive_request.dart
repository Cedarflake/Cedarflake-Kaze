part of 'receive_page.dart';

const _labelOnlyStyle = ButtonStyle(padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 8)));

/// Desktop and phone share the same session-bound prompt and child routes.
Future<void> showReceiveRequest(BuildContext context, ViewProvider<ReceivePageVm> provider, {required bool desktop}) async {
  final ref = context.ref;
  final initialVm = ref.read(provider);
  final feedback = ValueNotifier<String?>(null);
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
        feedback.value = t.sendTab.selectFiles;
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
          succeeded = await tryCopyText(message);
        }
      } on Exception {
        succeeded = false;
      } finally {
        messageActionPending = false;
      }
      if (!context.mounted || !owns(vm)) return;
      if (!succeeded) {
        feedback.value = openLink ? t.failures.openLink : t.failures.copy;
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
            feedback: feedback,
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
    feedback.dispose();
    ref.dispose(provider);
  }
}

class _ReceiveRequest extends StatelessWidget {
  const _ReceiveRequest({
    required this.vm,
    required this.selected,
    required this.feedback,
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
  final ValueNotifier<String?> feedback;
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
    final largeText = WorkspaceSurface.hasLargeText(context);
    final heading = Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Semantics(
        header: true,
        child: Text(title, style: largeText ? theme.textTheme.titleMediumEmphasized : theme.textTheme.titleLargeEmphasized),
      ),
    );
    final sender = ListTile(
      titleAlignment: ListTileTitleAlignment.center,
      contentPadding: EdgeInsets.zero,
      horizontalTitleGap: 12,
      leading: largeText && message != null
          ? null
          : TransferTileSlot(
              child: Center(child: DeviceAvatar(device: device)),
            ),
      title: Text(ReceivedContent.displayName(nickname ?? device.alias), maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: !vm.showSenderInfo
          ? Text(t.safety.unverified)
          : device.deviceModel == null || (message != null && largeText)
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
          feedback.value = null;
          final selection = context.notifier(selectedReceivingFilesProvider);
          if (checked == true) {
            selection.select(file);
          } else {
            selection.unselect(file.id);
          }
        },
      );
    }

    final accept = FilledButton.icon(
      onPressed: changingFolder || selected.isEmpty || vm.status != SessionStatus.waiting ? null : onAccept,
      style: largeText ? _labelOnlyStyle : null,
      icon: largeText ? null : const Icon(Symbols.download_rounded),
      label: Text(t.general.accept),
    );
    final notice = ValueListenableBuilder(
      valueListenable: feedback,
      builder: (context, text, _) => text == null
          ? const SizedBox.shrink()
          : ConstrainedBox(
              constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .20),
              child: SingleChildScrollView(primary: false, child: TransferNotice(message: text)),
            ),
    );
    return SafeArea(
      top: false,
      minimum: desktop ? const EdgeInsets.all(24) : const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .78),
        child: message != null && !terminal
            ? _MessageRequest(
                desktop: desktop,
                heading: heading,
                message: message,
                sender: sender,
                notice: notice,
                onClose: onAccept,
                onCopy: onCopy,
                onOpen: vm.isLink ? onOpen : null,
              )
            : Column(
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
                            if (failure != null) SliverToBoxAdapter(child: TransferNotice(message: failure.hint)),
                            if (!terminal) ...[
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
                  if (!terminal) notice,
                  if (terminal)
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: FilledButton.tonal(onPressed: onDismiss, child: Text(t.general.close)),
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
                                accept,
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
                          child: FilledButton.tonal(onPressed: onDismiss, style: largeText ? _labelOnlyStyle : null, child: Text(t.general.decline)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: accept),
                      ],
                    ),
                ],
              ),
      ),
    );
  }
}

class _MessageRequest extends StatelessWidget {
  const _MessageRequest({
    required this.desktop,
    required this.heading,
    required this.message,
    required this.sender,
    required this.notice,
    required this.onClose,
    required this.onCopy,
    required this.onOpen,
  });

  final bool desktop;
  final Widget heading;
  final String message;
  final Widget sender;
  final Widget notice;
  final VoidCallback onClose;
  final VoidCallback onCopy;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final body = Material(
      color: theme.colorScheme.surfaceContainerHighest,
      shape: transferTileShape,
      child: Padding(
        padding: transferDetailPadding,
        child: SelectableText(message, style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurface)),
      ),
    );
    final largeText = WorkspaceSurface.hasLargeText(context);
    final labelOnly = largeText || (desktop && onOpen != null);
    final style = labelOnly ? _labelOnlyStyle : null;
    final copyIcon = labelOnly ? null : const Icon(Symbols.content_copy_rounded);
    final actions = OverflowBar(
      overflowAlignment: OverflowBarAlignment.end,
      overflowSpacing: 8,
      spacing: 8,
      children: [
        TextButton(onPressed: onClose, style: style, child: Text(t.general.close)),
        if (onOpen == null)
          FilledButton.icon(onPressed: onCopy, style: style, icon: copyIcon, label: Text(t.general.copy))
        else ...[
          FilledButton.tonalIcon(onPressed: onCopy, style: style, icon: copyIcon, label: Text(t.general.copy)),
          FilledButton.icon(
            onPressed: onOpen,
            style: style,
            icon: labelOnly ? null : const Icon(Symbols.open_in_new_rounded),
            label: Text(t.general.open),
          ),
        ],
      ],
    );
    return LayoutBuilder(
      builder: (context, bounds) {
        final paired = !desktop && CompactTransferColumns.fits(context, bounds.maxWidth);
        final scale = MediaQuery.textScalerOf(context);
        final inline = !paired && bounds.maxWidth >= 450 && bounds.maxHeight >= 240 && scale.scale(14) <= 18;
        // The source must be visible before opening a long link. On a short
        // viewport it can scroll with the title instead of squeezing the text.
        final stacked = !paired && !inline;
        final pinSender = stacked && bounds.maxHeight >= 320 && bounds.maxHeight >= scale.scale(320);
        final content = SingleChildScrollView(
          primary: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!largeText || pinSender || paired) heading,
              if (stacked && !pinSender) ...[sender, const SizedBox(height: 8)],
              body,
            ],
          ),
        );
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Flexible(
              child: paired
                  ? CompactTransferColumns(
                      start: content,
                      end: SingleChildScrollView(primary: false, child: sender),
                    )
                  : content,
            ),
            if (pinSender) ...[const SizedBox(height: 8), sender],
            notice,
            const SizedBox(height: 12),
            if (inline)
              Row(
                spacing: 12,
                children: [
                  Expanded(child: sender),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: bounds.maxWidth * .58),
                    child: actions,
                  ),
                ],
              )
            else
              Align(alignment: AlignmentDirectional.centerEnd, child: actions),
          ],
        );
      },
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
    Widget button(VoidCallback open, {FocusNode? focus, bool expanded = false}) {
      final action = TextButton.icon(
        focusNode: focus,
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
        label: Semantics(
          tooltip: fullPath,
          child: Text(name.isEmpty ? fullPath : name, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      );
      // Keep the path on the action when the menu takes over Escape.
      if (expanded) return action;
      return Semantics(
        container: true,
        child: Tooltip(message: fullPath, excludeFromSemantics: true, child: action),
      );
    }

    if (onRestore == null) return button(onOptions);
    return TransferMenuButton(
      label: fullPath,
      button: (focus, toggle, expanded) => button(toggle, focus: focus, expanded: expanded),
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
