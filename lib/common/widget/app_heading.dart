import 'package:material_ui/material_ui.dart';
import 'package:portfolio/common/theme/app_text_style.dart';
import 'package:portfolio/common/util/size_utils.dart';

/// Text marked as a heading, so screen readers can jump between sections.
class AppHeading extends StatelessWidget {
  const AppHeading(this.text, {super.key, this.level = 2, this.style});

  final String text;
  final int level;

  /// Defaults to the section title style.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      headingLevel: level,
      child: Text(
        text,
        style: style ?? appHeadingStyle(context.fluid(34, 4, 54)),
      ),
    );
  }
}
