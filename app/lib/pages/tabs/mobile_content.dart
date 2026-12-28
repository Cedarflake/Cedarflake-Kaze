part of 'mobile_transfer.dart';

class _ChooseContentBanner extends StatelessWidget {
  const _ChooseContentBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labels = t.sendTab.mobile;
    return Semantics(
      button: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 144),
        child: TransferBanner(
          compact: true,
          icon: Symbols.upload_file_rounded,
          title: labels.chooseContent,
          subtitle: Text(
            labels.contentHint,
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onPrimaryContainer),
            textAlign: TextAlign.center,
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}

class _DraftHeader extends StatelessWidget {
  const _DraftHeader({required this.files, required this.onAdd, required this.onClear});
  final List<CrossFile> files;
  final VoidCallback onAdd;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final largeText = WorkspaceSurface.hasLargeText(context);
    final clear = t.sendTab.mobile.clear;
    return LayoutBuilder(
      builder: (context, bounds) {
        final scaler = MediaQuery.textScalerOf(context);
        final clearWidth = TextPainter.computeWidth(
          text: TextSpan(text: clear, style: Theme.of(context).textTheme.labelLarge),
          textDirection: Directionality.of(context),
          textScaler: scaler,
          locale: Localizations.maybeLocaleOf(context),
        );
        // Keep room for the file summary when a translated action is long.
        final compactClear = largeText || clearWidth + 32 + kMinInteractiveDimension + scaler.scale(128) > bounds.maxWidth;
        return TransferSectionHeader(
          title: largeText ? t.sendTab.title : t.sendTab.selection.pending,
          detail: transferSelectionSummary(files),
          actions: [
            if (compactClear)
              IconButton(tooltip: clear, onPressed: onClear, icon: const Icon(Symbols.deselect_rounded))
            else
              TextButton(onPressed: onClear, child: Text(clear)),
            IconButton(tooltip: t.general.add, icon: const Icon(Symbols.add_rounded), onPressed: onAdd),
          ],
        );
      },
    );
  }
}

typedef _ContentSubmission = ({List<CrossFile> files, RecipientDraft recipients, List<Device> presented});

class _ContentSheet extends StatelessWidget {
  const _ContentSheet({required this.targets});
  final _Recipients targets;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(sendTabVmProvider);
    final files = vm.selectedFiles;
    final labels = t.sendTab.mobile;
    final theme = Theme.of(context);
    return ValueListenableBuilder(
      valueListenable: targets,
      builder: (context, draft, _) {
        final selected = draft.devices;
        final directed = selected.isNotEmpty;
        final active = draft.selection.resolve(vm.nearbyDevices);
        final heading = directed ? sendLabel(vm, active) : labels.chooseContent;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _ContentSources(
                  heading: directed
                      ? Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: TextButton.icon(
                            style: TextButton.styleFrom(padding: const EdgeInsetsDirectional.only(end: 8)),
                            iconAlignment: IconAlignment.end,
                            onPressed: () async {
                              final choice = await TransferSteps.open<RecipientDraft>(context, _ChooseRecipients(initial: selected));
                              if (!context.mounted || choice == null || !TransferSteps.isCurrent(context)) return;
                              targets.value = choice;
                            },
                            label: Text(
                              heading,
                              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            icon: const Icon(Symbols.edit_rounded),
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: TransferSectionHeader(title: heading, actions: const []),
                        ),
                ),
              ),
            ),
            if (files.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(transferSelectionSummary(files), style: theme.textTheme.bodySmall),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      key: SendActionKey(files, active),
                      onPressed: directed && active.isEmpty
                          ? null
                          : () => Navigator.pop<_ContentSubmission>(context, directed ? (files: files, recipients: draft, presented: active) : null),
                      child: Text(directed ? t.sendTab.title : t.general.done),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ContentSources extends StatelessWidget {
  const _ContentSources({this.heading});

  final Widget? heading;

  @override
  Widget build(BuildContext context) {
    final labels = t.sendTab.mobile;
    final theme = Theme.of(context);
    final short = WorkspaceSurface.hasCompactHeight(context);
    Widget browse(FilePickerOption option, String label, String hint) => ListTile(
      contentPadding: const EdgeInsetsDirectional.only(start: 12),
      horizontalTitleGap: short ? 8 : null,
      shape: transferTileShape,
      leading: Icon(option.icon),
      onTap: () => _pick(context, option),
      title: Text(label, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
      subtitle: Text(hint, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
      trailing: const TransferRowArrow(),
    );

    final storage = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ?heading,
        browse(FilePickerOption.otherFiles, labels.browse, labels.browseHint),
        browse(FilePickerOption.folder, labels.folder, labels.folderHint),
      ],
    );
    final sources = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TransferSourceGroup.media(options: FilePickerOption.mediaSources(theme.platform), onPick: (source) => _pick(context, source)),
        const SizedBox(height: 6),
        OverflowBar(
          alignment: MainAxisAlignment.spaceEvenly,
          overflowAlignment: OverflowBarAlignment.center,
          children: [
            for (final option in [FilePickerOption.text, FilePickerOption.clipboard])
              TextButton.icon(
                onPressed: () => _pick(context, option),
                icon: Icon(option.icon, size: 20),
                label: Text(option.label, textAlign: TextAlign.center),
              ),
          ],
        ),
        const SizedBox(height: 8),
      ],
    );

    return LayoutBuilder(
      builder: (context, bounds) => CompactTransferColumns.fits(context, bounds.maxWidth)
          ? CompactTransferColumns(start: storage, end: sources)
          : Column(children: [storage, const SizedBox(height: 12), sources]),
    );
  }
}
