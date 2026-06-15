
import 'package:flutter/material.dart';
import 'package:weather_app/app/core/constants/app_colors.dart';

enum AppTheme { light, dark }

class AppThemeData {
  AppThemeData._();
  static const Color _primary = Color(0xFF1565C0);

  static final ThemeData light = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.textPrimary,
    scaffoldBackgroundColor: Colors.lightBlueAccent,

    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.deepOrangeAccent,
      foregroundColor: Colors.blueGrey,
      elevation: 1,
    ),
    colorScheme: ColorScheme.light(
      primary: Colors.brown,
      secondary: Colors.cyan,
      error: Colors.redAccent,
    ),
   
  );

  static final ThemeData dark = ThemeData(
    brightness: Brightness.dark,
    primaryColor: Colors.greenAccent,
    scaffoldBackgroundColor: Colors.black,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.pinkAccent,
      elevation: 0,
    ),
    colorScheme: ColorScheme.dark(
      primary: Colors.deepPurple,
      secondary: Colors.purpleAccent,
      error: Colors.redAccent,
    ),
  );
}