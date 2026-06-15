// import 'package:flutter/material.dart';
// import 'package:weather_app/app/screens/dashboard.dart';

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(debugShowCheckedModeBanner: false, home: Dashboard());
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/app/core/theme/app_theme.dart';
import 'package:weather_app/app/core/theme/theme_state.dart';
import 'package:weather_app/app/core/theme/themecubit.dart';
import 'package:weather_app/presentation/bloc/forecast/forecast_cubit.dart';
import 'package:weather_app/presentation/bloc/weather/weather_block.dart';
import 'package:weather_app/presentation/pages/home/home_pages.dart';
import 'injection_container.dart';

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<ThemeCubit>()),
        BlocProvider(create: (_) => sl<WeatherBloc>()),
        BlocProvider(create: (_) => sl<ForecastCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            title: 'Weather App',
            debugShowCheckedModeBanner: false,
            theme: AppThemeData.light,
            darkTheme: AppThemeData.dark,
            themeMode: state.isDark ? ThemeMode.dark : ThemeMode.light,
            home: const HomePage(),
          );
        },
      ),
    );
  }
}
