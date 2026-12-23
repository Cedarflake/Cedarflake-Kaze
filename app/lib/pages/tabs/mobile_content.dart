part of 'mobile_transfer.dart';

class _DraftHeader extends StatelessWidget {
  const _DraftHeader({required this.files, required this.onAdd, required this.onClear});
  final List<CrossFile> files;
  final VoidCallback onAdd;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final largeText = WorkspaceSurface.hasCompactHeight(context) && MediaQuery.textScalerOf(context).scale(14) > 21;
    return TransferSectionHeader(
      title: largeText ? t.sendTab.title : t.sendTab.selection.pending,
      detail: _summary(files),
      actions: [
        if (largeText)
          IconButton(tooltip: t.sendTab.mobile.clear, onPressed: onClear, icon: const Icon(Symbols.deselect_rounded))
        else
          TextButton(onPressed: onClear, child: Text(t.sendTab.mobile.clear)),
        IconButton(tooltip: t.general.add, icon: const Icon(Symbols.add_rounded), onPressed: onAdd),
      ],
    );
  }
}

class _SelectionRow extends StatelessWidget {
  const _SelectionRow({required this.file, required this.checked, required this.onChanged, super.key});
  final CrossFile file;
  final bool checked;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) => CheckboxListTile(
    shape: transferTileShape,
    // The trailing checkbox already insets its 18 dp mark within a 40 dp target.
    contentPadding: const EdgeInsetsDirectional.only(start: 16, end: 4),
    horizontalTitleGap: 12,
    dense: WorkspaceSurface.hasCompactHeight(context),
    value: checked,
    secondary: SmartFileThumbnail.fromCrossFile(file),
    title: transferItemTitle(
      _fileLabel(file),
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
      isMessage: file.fileType == FileType.text && file.bytes != null,
    ),
    subtitle: Text(
      transferFileDetails(file.name, file.size.asReadableFileSize),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
    ),
    onChanged: onChanged,
  );
}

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
      builder: (context, selected, _) {
        final directed = selected.isNotEmpty;
        final heading = directed ? sendLabel(vm, selected) : labels.chooseContent;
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
                            style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 8)),
                            iconAlignment: IconAlignment.end,
                            onPressed: () => showTransferSheet<void>(context, _ChooseRecipients(targets: targets)),
                            label: Text(
                              heading,
                              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            icon: const Icon(Symbols.expand_more_rounded),
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.fromLTRB(8, 4, 8, 12),
                          child: Text(heading, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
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
                        child: Text(_summary(files), style: theme.textTheme.bodySmall),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: () => Navigator.pop(context, directed),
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
    final textScale = MediaQuery.textScalerOf(context).scale(14);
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
    Widget sources({required bool paired}) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = paired && textScale > 21
                ? 1
                : textScale > 21 || constraints.maxWidth < 300
                ? 2
                : 3;
            final width = (constraints.maxWidth - (columns - 1) * 8) / columns;
            return Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final option in FilePickerOption.mediaSources(theme.platform))
                  SizedBox(
                    width: width,
                    child: TransferSourceButton(option: option, compact: true, onPick: (source) => _pick(context, source)),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            for (final option in [FilePickerOption.text, FilePickerOption.clipboard])
              Expanded(
                child: TextButton.icon(
                  onPressed: () => _pick(context, option),
                  icon: Icon(option.icon, size: 20),
                  label: Text(option.label),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
      ],
    );

    return LayoutBuilder(
      builder: (context, bounds) => CompactTransferColumns.fits(context, bounds.maxWidth)
          ? CompactTransferColumns(start: storage, end: sources(paired: true))
          : Column(children: [storage, const SizedBox(height: 12), sources(paired: false)]),
    );
  }
}
