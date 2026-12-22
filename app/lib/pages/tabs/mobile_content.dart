part of 'mobile_transfer.dart';

class _DraftHeader extends StatelessWidget {
  const _DraftHeader({required this.files, required this.onAdd});
  final List<CrossFile> files;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) => TransferSectionHeader(
    title: t.sendTab.selection.pending,
    detail: _summary(files),
    actions: [
      TextButton(
        onPressed: () => context.redux(selectedSendingFilesProvider).dispatch(ClearSelectionAction()),
        child: Text(t.sendTab.mobile.clear),
      ),
      IconButton(tooltip: t.general.add, icon: const Icon(Symbols.add_rounded), onPressed: onAdd),
    ],
  );
}

class _SelectionRow extends StatelessWidget {
  const _SelectionRow({required this.file, required this.checked, required this.onChanged, super.key});
  final CrossFile file;
  final bool checked;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) => CheckboxListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 4),
    value: checked,
    secondary: SmartFileThumbnail.fromCrossFile(file),
    title: Text(
      _fileLabel(file),
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    ),
    subtitle: Text(
      file.size.asReadableFileSize,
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
    final textScale = MediaQuery.textScalerOf(context).scale(14);
    Widget browse(FilePickerOption option, String label, String hint) => ListTile(
      contentPadding: const EdgeInsetsDirectional.only(start: 8),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
      leading: Icon(option.icon),
      onTap: () => _pick(context, option),
      title: Text(label, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
      subtitle: Text(hint, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
      trailing: const TransferRowArrow(),
    );

    return ValueListenableBuilder(
      valueListenable: targets,
      builder: (context, selected, _) {
        final directed = selected.isNotEmpty;
        final heading = directed ? _sendLabel(vm, selected) : labels.chooseContent;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (directed)
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton.icon(
                          style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 8)),
                          iconAlignment: IconAlignment.end,
                          onPressed: () => _sheet<void>(context, _ChooseRecipients(targets: targets)),
                          label: Text(
                            heading,
                            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          icon: const Icon(Symbols.expand_more_rounded),
                        ),
                      )
                    else
                      Padding(
                        padding: const EdgeInsets.fromLTRB(8, 4, 8, 12),
                        child: Text(heading, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
                      ),
                    browse(FilePickerOption.otherFiles, labels.browse, labels.browseHint),
                    browse(FilePickerOption.folder, labels.folder, labels.folderHint),
                    const SizedBox(height: 12),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final columns = textScale > 21 || constraints.maxWidth < 300 ? 2 : 3;
                        final width = (constraints.maxWidth - (columns - 1) * 8) / columns;
                        return Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            for (final option in const [
                              FilePickerOption.camera,
                              FilePickerOption.albums,
                              FilePickerOption.images,
                              FilePickerOption.videos,
                              FilePickerOption.audio,
                              FilePickerOption.app,
                            ])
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
