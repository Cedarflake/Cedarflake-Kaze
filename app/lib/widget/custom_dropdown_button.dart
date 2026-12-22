// Modified by Cedarflake for Kaze: keep dropdown styling independent of text inputs.
import 'package:localsend_app/widget/tv_focus_ring.dart';
import 'package:material_ui/material_ui.dart';

/// A [DropdownButton] with a custom theme.
/// Currently, there is no easy way to apply color and border radius to all [DropdownButton].
class CustomDropdownButton<T> extends StatelessWidget {
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T>? onChanged;
  final bool expanded;

  const CustomDropdownButton({
    required this.value,
    required this.items,
    this.onChanged,
    this.expanded = true,
  });

  @override
  Widget build(BuildContext context) {
    const borderRadius = BorderRadius.all(Radius.circular(5));
    const shape = RoundedRectangleBorder(borderRadius: borderRadius);
    return TvFocusRing.around(
      shape: shape,
      child: Material(
        color: Theme.of(context).colorScheme.secondaryContainer,
        shape: shape,
        child: DropdownButton<T>(
          value: value,
          isExpanded: expanded,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          underline: Container(),
          borderRadius: borderRadius,
          items: items,
          onChanged: onChanged == null
              ? null
              : (value) {
                  if (value != null) {
                    onChanged!(value);
                  }
                },
        ),
      ),
    );
  }
}
