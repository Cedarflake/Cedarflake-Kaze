import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:material_ui/material_ui.dart';

/// A menu and its trigger share focus so Escape returns to the same control.
class TransferMenuButton extends StatefulWidget {
  const TransferMenuButton({
    required this.label,
    required this.button,
    required this.menuChildren,
    this.controller,
    this.onClose,
    this.style,
    this.alignmentOffset = Offset.zero,
    this.consumeOutsideTap = false,
    super.key,
  });

  TransferMenuButton.icon({
    required String label,
    required IconData icon,
    required List<Widget> menuChildren,
    MenuController? controller,
    VoidCallback? onClose,
    Key? key,
  }) : this(
         key: key,
         label: label,
         controller: controller,
         onClose: onClose,
         consumeOutsideTap: true,
         menuChildren: menuChildren,
         button: (focus, toggle, expanded) => IconButton(
           focusNode: focus,
           onPressed: toggle,
           tooltip: expanded ? null : label,
           icon: Icon(icon, semanticLabel: expanded ? label : null),
         ),
       );

  final String label;
  final Widget Function(FocusNode focus, VoidCallback toggle, bool expanded) button;
  final List<Widget> menuChildren;
  final MenuController? controller;
  final VoidCallback? onClose;
  final MenuStyle? style;
  final Offset alignmentOffset;
  final bool consumeOutsideTap;

  @override
  State<TransferMenuButton> createState() => _TransferMenuButtonState();
}

class _TransferMenuButtonState extends State<TransferMenuButton> {
  final _focus = FocusNode();

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    // The menu and a neighbouring filename tooltip need distinct traversal parents.
    container: true,
    child: MenuAnchor(
      controller: widget.controller,
      onClose: widget.onClose,
      childFocusNode: _focus,
      animated: !KazeMotion.reduced(context),
      semanticLabel: widget.label,
      consumeOutsideTap: widget.consumeOutsideTap,
      reservedPadding: const EdgeInsets.all(16),
      style: widget.style,
      alignmentOffset: widget.alignmentOffset,
      menuChildren: widget.menuChildren,
      builder: (context, controller, _) => widget.button(
        _focus,
        () => controller.isOpen ? controller.close() : controller.open(),
        controller.isOpen,
      ),
    ),
  );
}
