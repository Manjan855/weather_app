import 'package:flutter/material.dart';
import 'package:weather_app/app/screens/home_screen.dart';
import 'package:weather_app/app/screens/profile_screen.dart';
import 'package:weather_app/app/screens/weather_screen.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    WeatherScreen(),
    ProfileScreen(),
  ];

  double temperature = 27; // later dynamic

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,

        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "${temperature.toInt()}",
              style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            ),
            const Text("°C", style: TextStyle(fontSize: 20)),
          ],
        ),

        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.blue.withOpacity(0.6),
                Colors.purple.withOpacity(0.6),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              // TODO: refresh weather
            },
          ),
        ],
      ),

      body: SafeArea(
        child: IndexedStack(index: currentIndex, children: screens),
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
        backgroundColor: Colors.black.withOpacity(0.6),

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
