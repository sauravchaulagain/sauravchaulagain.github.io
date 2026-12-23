import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_dimension.dart';
import 'package:portfolio/common/util/size_utils.dart';

/// Keeps content in the centered page column.
class PageSection extends StatelessWidget {
  const PageSection({
    super.key,
    required this.child,
    this.topPadding = 0,
    this.bottomPadding = 0,
  });

  final Widget child;
  final double topPadding;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: AppDimension.pageMaxWidth),
        padding: EdgeInsets.fromLTRB(
          context.edgeSpacing,
          topPadding,
          context.edgeSpacing,
          bottomPadding,
        ),
        child: child,
      ),
    );
  }
}
