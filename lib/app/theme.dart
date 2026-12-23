import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app_colors.dart';

class CustomTheme {
  static final ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.appPrimaryColor,
      primary: AppColors.appPrimaryColor,
      surface: AppColors.white,
    ),
    scaffoldBackgroundColor: AppColors.white,
  );
}
