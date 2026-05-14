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
        BlocProvider(create: (_) => sl<WeatherBloc>()),
        BlocProvider(create: (_) => sl<ForecastCubit>()), 
      ],
      child: MaterialApp(
        title: 'Weather App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(fontFamily: 'Poppins'),
        home: const HomePage(),
      ),
    );
  }
}
