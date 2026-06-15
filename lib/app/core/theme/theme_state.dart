import 'package:weather_app/app/core/theme/app_theme.dart';

class ThemeState {
  final AppTheme mode;
  const ThemeState(this.mode);
  bool get isDark => mode == AppTheme.dark;

  @override
  bool operator ==(Object other) => other is ThemeState && other.mode == mode;

  @override
  int get hashCode => mode.hashCode;
}
