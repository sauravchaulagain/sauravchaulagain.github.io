import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_dimension.dart';

extension SizeUtils on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;

  bool get isTabletUp => screenWidth >= AppDimension.tabletWidth;

  bool get isDesktop => screenWidth >= AppDimension.desktopWidth;

  /// Space between the content and the sides of the screen.
  double get edgeSpacing =>
      isTabletUp ? AppDimension.edgeSpacing : AppDimension.phoneEdgeSpacing;

  /// Space above and below each section of the page.
  double get sectionSpacing => fluid(72, 8.5, 120);

  /// A size that is [percent] of the screen width, kept within [min] and [max].
  double fluid(double min, double percent, double max) =>
      (screenWidth * percent / 100).clamp(min, max);
}
