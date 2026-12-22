part of 'receive_page.dart';

/// Keep the existing route name so cancellation also closes verification and file options.
Future<void> showMobileReceiveSheet(BuildContext context, ViewProvider<ReceivePageVm> provider) async {
  final ref = context.ref;
  var accepted = false;
  try {
    await showModalBottomSheet<void>(
      context: context,
      routeSettings: RouteSettings(name: '$ReceivePage'),
      useSafeArea: true,
      isScrollControlled: true,
      showDragHandle: true,
      sheetAnimationStyle: KazeMotion.reduced(context) ? AnimationStyle.noAnimation : null,
      builder: (context) => _ReceiveSheet(
        provider: provider,
        onAccept: () {
          if (accepted) return;
          final vm = ref.read(provider);
          if (vm.status != SessionStatus.waiting || ref.read(selectedReceivingFilesProvider).isEmpty) return;
          accepted = true;
          vm.onAccept();
        },
      ),
    );
    if (!accepted) {
      final vm = ref.read(provider);
      if (vm.status == SessionStatus.waiting) vm.onDecline();
      if (vm.status == SessionStatus.canceledBySender) vm.onClose();
    }
  } finally {
    ref.dispose(provider);
  }
}

class _ReceiveSheet extends StatelessWidget {
  const _ReceiveSheet({required this.provider, required this.onAccept});

  final ViewProvider<ReceivePageVm> provider;
  final VoidCallback onAccept;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(provider);
    final selected = context.watch(selectedReceivingFilesProvider);
    final favorite = context.watch(favoritesProvider.select((state) => state.findDevice(vm.sender)));
    final theme = Theme.of(context);
    final canceled = vm.status == SessionStatus.canceledBySender;
    final total = vm.files.where((file) => selected.containsKey(file.id)).fold<int>(0, (sum, file) => sum + file.size);
    final device = vm.sender;
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .78),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: canceled ? 2 : vm.files.length + 3,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 12),
                      child: Text(
                        canceled ? t.receivePage.canceled : t.sendTab.mobile.receive,
                        style: theme.textTheme.titleLarge,
                      ),
                    );
                  }
                  if (index == 1) {
                    return ListTile(
                      contentPadding: const EdgeInsetsDirectional.only(start: 4),
                      leading: CircleAvatar(child: Icon(device.deviceType.icon)),
                      title: Text(favorite?.alias ?? device.alias, maxLines: 2, overflow: TextOverflow.ellipsis),
                      subtitle: device.deviceModel == null || !vm.showSenderInfo
                          ? null
                          : Text(device.deviceModel!, maxLines: 1, overflow: TextOverflow.ellipsis),
                      trailing: vm.showSenderInfo && device.https
                          ? IconButton(
                              tooltip: t.verifyPage.title,
                              icon: const Icon(Symbols.verified_user_rounded),
                              onPressed: () => context.push(() => VerifyPage(fingerprint: CombinedFingerprint.load(context, device.fingerprint))),
                            )
                          : null,
                    );
                  }
                  if (index == 2) {
                    return Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${t.sendTab.mobile.selected(n: selected.length)} · ${total.asReadableFileSize}',
                            style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary),
                          ),
                        ),
                        TextButton(onPressed: () => context.push(() => ReceiveOptionsPage(vm)), child: Text(t.receiveOptionsPage.title)),
                      ],
                    );
                  }
                  final file = vm.files[index - 3];
                  return CheckboxListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                    title: Text(selected[file.id] ?? file.fileName, maxLines: 2, overflow: TextOverflow.ellipsis),
                    subtitle: Text(file.size.asReadableFileSize),
                    secondary: Icon(file.fileType.icon),
                    value: selected.containsKey(file.id),
                    onChanged: (checked) {
                      final selection = context.notifier(selectedReceivingFilesProvider);
                      if (checked == true) {
                        selection.select(file);
                      } else {
                        selection.unselect(file.id);
                      }
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            if (canceled)
              FilledButton.tonal(onPressed: () => Navigator.pop(context), child: Text(t.general.close))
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
