import 'package:localsend_app/feature/selection/application/selection_picker_workflow.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

extension PickerFeedbackText on PickerFeedback {
  String get message => switch (this) {
    PickerFeedback.cameraFailed => t.sendTab.cameraFailed,
    PickerFeedback.mediaFailed => t.sendTab.mediaFailed,
    PickerFeedback.readFailed => t.sendTab.readFailed,
    PickerFeedback.storageFull => t.sendTab.storageFull,
    PickerFeedback.emptyClipboard => t.general.noItemInClipboard,
    PickerFeedback.clipboardUnavailable => t.failures.clipboardRead,
    PickerFeedback.emptyFolder => t.sendTab.mobile.emptyFolder,
    PickerFeedback.pickerFailed => t.sendTab.pickerFailed,
    PickerFeedback.unreadableSelection => t.sendTab.unreadableSelection,
    PickerFeedback.permission => t.dialogs.noPermission.content,
  };
}

/// A sheet covers its scaffold. Keep selection feedback and delayed progress
/// inside the same surface, including when a native picker returns a partial list.
class PickerFeedbackArea extends StatefulWidget {
  const PickerFeedbackArea({required this.child, this.inForm = false, super.key});

  final Widget child;
  final bool inForm;

  static PickerFeedbackAreaState? maybeOf(BuildContext context) => context.findAncestorStateOfType<PickerFeedbackAreaState>();

  @override
  State<PickerFeedbackArea> createState() => PickerFeedbackAreaState();
}

class PickerFeedbackAreaState extends State<PickerFeedbackArea> implements PickerLoading {
  PickerFeedback? _feedback;
  bool get hasFeedback => _feedback != null;
  bool _loading = false;

  void show(PickerFeedback? feedback) {
    if (mounted && _feedback != feedback) setState(() => _feedback = feedback);
  }

  @override
  Future<T> during<T>(Future<T> work) async {
    if (mounted) setState(() => _loading = true);
    try {
      return await work;
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controls = Stack(
      alignment: Alignment.center,
      children: [
        ExcludeFocus(
          excluding: _loading,
          child: AbsorbPointer(absorbing: _loading, child: widget.child),
        ),
        if (_loading) Positioned.fill(child: LoadingContent.overlay(semanticsLabel: t.sendTab.preparingShare)),
      ],
    );
    if (widget.inForm) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [controls, if (_feedback case final feedback?) _notice(feedback)],
      );
    }
    // Let short notices take only the space they need. Equal flex factors
    // would clip the last row of sources even on a tall phone.
    return LayoutBuilder(
      builder: (context, bounds) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Flexible(
            child: Material(type: MaterialType.transparency, clipBehavior: Clip.hardEdge, child: controls),
          ),
          if (_feedback case final feedback?) _sheetNotice(context, feedback, bounds.maxHeight),
        ],
      ),
    );
  }

  Widget _sheetNotice(BuildContext context, PickerFeedback feedback, double height) {
    final tight = height < 360 || MediaQuery.textScalerOf(context).scale(14) > 19;
    final message = SingleChildScrollView(
      key: ValueKey(feedback),
      primary: false,
      child: _notice(feedback, inlineClose: tight),
    );
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: height * .45),
      child: Padding(
        padding: EdgeInsetsDirectional.only(start: 16, end: tight ? 4 : 16),
        child: tight
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: message),
                  IconButton(tooltip: t.general.close, onPressed: () => show(null), icon: const Icon(Symbols.close_rounded)),
                ],
              )
            : message,
      ),
    );
  }

  Widget _notice(PickerFeedback feedback, {bool inlineClose = false}) => TransferNotice(
    message: feedback.message,
    error: feedback != PickerFeedback.emptyClipboard && feedback != PickerFeedback.emptyFolder,
    action: widget.inForm || inlineClose ? null : TextButton(onPressed: () => show(null), child: Text(t.general.close)),
  );
}
