// import 'package:flutter/material.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             SizedBox(
//               height: MediaQuery.sizeOf(context).height,
//               width: double.infinity,
//               child: Stack(
//                 children: [
//                   Image.asset(
//                     "assets/weather1.png",
//                     width: double.infinity,
//                     height: double.infinity,
//                     fit: BoxFit.cover,
//                   ),
//                   Positioned(
//                     top: 100,
//                     left: 150,
//                     child: Text(
//                       "Kathmandu",
//                       style: TextStyle(
//                         fontSize: 50,
//                         fontWeight: FontWeight(600),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     top: 140,
//                     left: 250,
//                     child: Text(
//                       "22",
//                       style: TextStyle(
//                         fontSize: 90,
//                         fontWeight: FontWeight(600),
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     top: 235,
//                     left: 220,
//                     child: Text(
//                       "Mostly Clear",
//                       style: TextStyle(
//                         fontSize: 30,
//                         fontWeight: FontWeight(600),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     top: 270,
//                     left: 250,
//                     child: Row(
//                       children: [
//                         Text(
//                           "H:",
//                           style: TextStyle(
//                             fontSize: 25,
//                             fontWeight: FontWeight(600),
//                           ),
//                         ),
//                         SizedBox(width: 25),
//                         Text(
//                           "L:",
//                           style: TextStyle(
//                             fontSize: 25,
//                             fontWeight: FontWeight(600),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Positioned(
//                     top: 350,
//                     left: 115,
//                     child: Image.asset("assets/House.png", width: 400),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/presentation/bloc/weather/weather_block.dart';

import 'package:weather_app/presentation/bloc/weather/weather_event.dart';
import 'package:weather_app/presentation/bloc/weather/weather_state.dart';

import 'package:weather_app/presentation/widgets/current_weather_card.dart';
import 'package:weather_app/presentation/widgets/load_shimmer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherBloc, WeatherState>(
      builder: (context, state) {
        if (state is WeatherLoading) return const LoadingShimmer();
        if (state is WeatherLoaded) {
          return RefreshIndicator(
            onRefresh: () async =>
                context.read<WeatherBloc>().add(RefreshWeather()),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(24),
              child: CurrentWeatherCard(weather: state.weather),
            ),
          );
        }
        if (state is WeatherError) {
          return Center(
            child: Text(
              state.message,
              style: const TextStyle(color: Colors.white),
            ),
          );
        }
        return const SizedBox(); // ✅ cleaner than Container with color
      },
    );
  }
}
