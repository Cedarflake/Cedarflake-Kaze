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

class _ContentSheet extends StatefulWidget {
  const _ContentSheet({required this.targets});
  final _Recipients targets;

  @override
  State<_ContentSheet> createState() => _ContentSheetState();
}

class _ContentSheetState extends State<_ContentSheet> {
  final _pending = _Recipients();
  LocalHistoryEntry? _choice;

  void _toggleRecipients() {
    if (!TransferSteps.isCurrent(context)) return;
    if (_choice case final entry?) {
      entry.remove();
      return;
    }
    // Keep Back local to the disclosure. Only Done commits the pending choice.
    _pending.value = RecipientDraft.selected(widget.targets.value.devices);
    final entry = LocalHistoryEntry(
      impliesAppBarDismissal: false,
      onRemove: () {
        if (mounted && _choice != null) setState(() => _choice = null);
      },
    );
    ModalRoute.of(context)!.addLocalHistoryEntry(entry);
    setState(() => _choice = entry);
  }

  void _confirm() {
    if (_choice == null || !TransferSteps.isCurrent(context)) return;
    widget.targets.value = _pending.value;
    _choice?.remove();
  }

  @override
  void dispose() {
    final entry = _choice;
    _choice = null;
    entry?.remove();
    _pending.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(sendTabVmProvider);
    final editing = _choice != null;
    return ValueListenableBuilder(
      valueListenable: widget.targets,
      builder: (context, draft, _) {
        final active = draft.selection.resolve(vm.nearbyDevices);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (draft.devices.isNotEmpty || editing)
                ValueListenableBuilder(
                  valueListenable: _pending,
                  builder: (context, pending, _) => _RecipientHeading(
                    label: sendLabel(vm, editing ? pending.selection.resolve(vm.nearbyDevices) : active),
                    expanded: editing,
                    onToggle: _toggleRecipients,
                    onAdd: (device) => _pending.value = _pending.value.select(device),
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: TransferSectionHeader(title: t.sendTab.mobile.chooseContent, actions: const []),
                ),
              Flexible(
                child: TransferSheetSwitch(
                  expanded: editing,
                  content: _ContentOptions(files: vm.selectedFiles, recipients: draft, active: active),
                  choices: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Flexible(
                        child: SingleChildScrollView(
                          primary: false,
                          child: _DeviceChoices(vm: vm, targets: _pending, showHeader: false),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: FilledButton(onPressed: _confirm, child: Text(t.general.done)),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _RecipientHeading extends StatelessWidget {
  const _RecipientHeading({required this.label, required this.expanded, required this.onToggle, required this.onAdd});

  final String label;
  final bool expanded;
  final VoidCallback onToggle;
  final ValueChanged<Device> onAdd;

  @override
  Widget build(BuildContext context) {
    final short = WorkspaceSurface.hasCompactHeight(context);
    return Row(
      children: [
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Semantics(
              expanded: expanded,
              child: TextButton.icon(
                style: TextButton.styleFrom(padding: const EdgeInsetsDirectional.only(end: 8)),
                iconAlignment: IconAlignment.end,
                onPressed: onToggle,
                label: Text(
                  label,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                  maxLines: short ? 1 : 2,
                  overflow: TextOverflow.ellipsis,
                ),
                icon: DisclosureArrow(expanded: expanded, size: 20),
              ),
            ),
          ),
        ),
        TransferTileSlot(child: expanded ? _AddDeviceButton(onSelect: onAdd) : null),
      ],
    );
  }
}

class _ContentOptions extends StatelessWidget {
  const _ContentOptions({required this.files, required this.recipients, required this.active});
  final List<CrossFile> files;
  final RecipientDraft recipients;
  final List<Device> active;

  @override
  Widget build(BuildContext context) {
    final directed = recipients.devices.isNotEmpty;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Flexible(
          child: SingleChildScrollView(key: PageStorageKey('content-sources'), primary: false, child: _ContentSources()),
        ),
        if (files.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 12),
            child: Row(
              children: [
                Expanded(child: Text(transferSelectionSummary(files), style: Theme.of(context).textTheme.bodySmall)),
                const SizedBox(width: 8),
                FilledButton(
                  key: SendActionKey(files, active),
                  onPressed: directed && active.isEmpty
                      ? null
                      : () => Navigator.pop<_ContentSubmission>(context, directed ? (files: files, recipients: recipients, presented: active) : null),
                  child: Text(directed ? t.sendTab.title : t.general.done),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _ContentSources extends StatelessWidget {
  const _ContentSources();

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
