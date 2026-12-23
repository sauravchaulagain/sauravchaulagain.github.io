import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_colors.dart';

TextStyle appTextStyle(
  double fontSize, {
  FontWeight fontWeight = FontWeight.w400,
  Color color = AppColors.textColor,
  double height = 1.6,
}) {
  return GoogleFonts.onest(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    height: height,
  );
}

/// Large headings: semi-bold, with tighter lines and letters.
TextStyle appHeadingStyle(
  double fontSize, {
  Color color = AppColors.textColor,
  double height = 1.1,
}) {
  return appTextStyle(
    fontSize,
    fontWeight: FontWeight.w600,
    color: color,
    height: height,
  ).copyWith(letterSpacing: fontSize * -0.03);
}
