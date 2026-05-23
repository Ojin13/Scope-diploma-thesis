import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';

class AppTheme {
  static const Color _colorSchemeSeed = Color(0xFF5EB54B); // Primary color

  static final light = ThemeData(
    colorSchemeSeed: _colorSchemeSeed,
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: lightCustomColors.backgroundColor,
    snackBarTheme: SnackBarThemeData(
      backgroundColor: lightCustomColors.containerDark,
    ),
    extensions: [lightCustomColors],
  );

  static final dark = ThemeData(
    colorSchemeSeed: _colorSchemeSeed,
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkCustomColors.backgroundColor,
    snackBarTheme: SnackBarThemeData(
      backgroundColor: darkCustomColors.containerDark,
    ),
    extensions: [darkCustomColors],
  );
}
