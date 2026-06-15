import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/app/core/theme/app_theme.dart';
import 'package:weather_app/app/core/theme/theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  static const _key = 'theme_mode';
  final SharedPreferences _prefs;

  ThemeCubit(this._prefs)
    : super(
        ThemeState(
          _prefs.getString(_key) == 'dark' ? AppTheme.dark : AppTheme.light,
        ),
      );

  Future<void> toggleTheme() async {
    final next = state.isDark ? AppTheme.light : AppTheme.dark;
    await _prefs.setString(_key, next.name);
    emit(ThemeState(next));
  }
}
