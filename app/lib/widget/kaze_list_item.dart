import 'package:material_ui/material_ui.dart';

/// Contained settings and actions share one outline, including when rows appear or disappear.
class KazeListGroup extends StatelessWidget {
  const KazeListGroup({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final (index, row) in children.indexed) KazeListItem(index: index, count: children.length, child: row),
    ],
  );
}

/// A contained list can be built lazily without measuring or clipping the whole group.
class KazeListItem extends StatelessWidget {
  const KazeListItem({required this.index, required this.count, required this.child, super.key});

  final int index;
  final int count;
  final Widget child;

  static const _outside = Radius.circular(16);
  static const _inside = Radius.circular(4);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: EdgeInsets.only(top: index == 0 ? 0 : 2),
      child: Card.filled(
        margin: EdgeInsets.zero,
        elevation: 0,
        semanticContainer: false,
        color: colors.brightness == Brightness.dark ? colors.surfaceContainerHigh : colors.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: index == 0 ? _outside : _inside,
            bottom: index == count - 1 ? _outside : _inside,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: child,
      ),
    );
  }
}
