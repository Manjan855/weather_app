import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/app/core/constants/app_colors.dart';
import 'package:weather_app/app/screens/home_screen.dart';
import 'package:weather_app/app/screens/profile_screen.dart';
import 'package:weather_app/app/screens/weather_screen.dart';

import 'package:weather_app/presentation/bloc/weather/weather_block.dart';
import 'package:weather_app/presentation/bloc/weather/weather_event.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    WeatherScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    context.read<WeatherBloc>().add(LoadWeatherByLocation());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.dayStart,
              AppColors.dayEnd,
              AppColors.nightStart,
            ],
          ),

          //   gradient: LinearGradient(
          //     begin: Alignment.topCenter,
          //     end: Alignment.bottomCenter,
          //     colors: [AppColors.dayStart, AppColors.dayEnd],
          //   ),
        ),
       
        child: SafeArea(
          child: IndexedStack(index: currentIndex, children: screens),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        backgroundColor: Colors.black.withValues(alpha: 0.6),
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.cloud), label: 'Weather'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
