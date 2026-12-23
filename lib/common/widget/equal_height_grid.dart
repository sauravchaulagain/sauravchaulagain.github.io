import 'package:material_ui/material_ui.dart';

/// Equal-width columns where every item in a row has the same height.
class EqualHeightGrid extends StatelessWidget {
  const EqualHeightGrid({
    super.key,
    required this.columns,
    required this.spacing,
    required this.children,
  });

  final int columns;
  final double spacing;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: spacing,
      children: columns == 1
          ? children
          : [
              for (var row = 0; row < children.length; row += columns)
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: spacing,
                    children: [
                      for (var i = row; i < row + columns; i++)
                        Expanded(
                          child: i < children.length
                              ? children[i]
                              : const SizedBox.shrink(),
                        ),
                    ],
                  ),
                ),
            ],
    );
  }
}
