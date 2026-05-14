import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/app/core/constants/app_colors.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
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
  static final ThemeData darkTheme = ThemeData(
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


class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.dark);

  void toggleTheme(bool isDark) {
    emit(isDark ? ThemeMode.dark : ThemeMode.light);
  }
}