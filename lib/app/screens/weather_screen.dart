import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:weather_app/app/core/utils/date_formatter.dart';
import 'package:weather_app/app/core/utils/weather_icon_mapper.dart';
import 'package:weather_app/presentation/bloc/forecast/forecast_cubit.dart';

import 'package:weather_app/presentation/bloc/weather/weather_block.dart';
import 'package:weather_app/presentation/bloc/weather/weather_event.dart';
import 'package:weather_app/presentation/bloc/weather/weather_state.dart';
import 'package:weather_app/presentation/widgets/load_shimmer.dart';

import 'package:weather_app/widget.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> fadeAnimation;
  late final Animation<Offset> slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openForecast() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.45,
          minChildSize: 0.3,
          maxChildSize: 0.9,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.7),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.all(16),
                children: [
                  // Drag handle
                  Center(
                    child: Container(
                      width: 50,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.white30,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  hourlyForecast(),
                  const SizedBox(height: 20),
                  weeklyForecast(),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocBuilder<WeatherBloc, WeatherState>(
      builder: (context, state) {
        // ── Loading ──────────────────────────────────────────
        if (state is WeatherLoading) return const LoadingShimmer();

        // ── Error ────────────────────────────────────────────
        if (state is WeatherError) {
          return Scaffold(
            body: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xff4facfe), Color(0xff00f2fe)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.wifi_off, color: Colors.white, size: 60),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: const TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () => context.read<WeatherBloc>().add(
                      LoadWeatherByLocation(),
                    ),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        
        if (state is WeatherLoaded) {
          final w = state.weather; // shorthand
          context.read<ForecastCubit>().loadForecast(
            state.weather.lat,
            state.weather.lon,
          );

          return Scaffold(
            body: Stack(
              children: [
                AnimatedContainer(
                  duration: const Duration(seconds: 3),
                  decoration: BoxDecoration(
                    gradient: _gradientByCondition(w.condition),
                  ),
                ),

                SafeArea(
                  child: RefreshIndicator(
                    onRefresh: () async => context.read<WeatherBloc>().add(
                      LoadWeatherByLocation(),
                    ),
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: FadeTransition(
                        opacity: fadeAnimation,
                        child: SlideTransition(
                          position: slideAnimation,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 40),

                              
                              Center(
                                child: Container(
                                  width: size.width * 0.85,
                                  padding: const EdgeInsets.all(24),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    color: Colors.white.withValues(alpha: 0.15),
                                    border: Border.all(
                                      color: Colors.white.withValues(
                                        alpha: 0.2,
                                      ),
                                    ),
                                  ),
                                  child: Center(
                                    child: Column(
                                      children: [
                                        
                                        Lottie.asset(
                                          WeatherIconMapper.getAnimation(
                                            w.condition,
                                          ),
                                          width: 120,
                                          height: 120,
                                          errorBuilder: (_, _, _) => const Icon(
                                            Icons.cloud,
                                            size: 80,
                                            color: Colors.white,
                                          ),
                                        ),

                                        const SizedBox(height: 10),

                                        Text(
                                          '${w.temperature.round()}°C',
                                          style: const TextStyle(
                                            fontSize: 48,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),

                                       
                                        Text(
                                          '${w.cityName}, ${w.country}',
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 18,
                                          ),
                                        ),

                                        const SizedBox(height: 6),

                                        Text(
                                          w.description.toUpperCase(),
                                          style: const TextStyle(
                                            color: Colors.white70,
                                          ),
                                        ),

                                        const SizedBox(height: 16),
                                        const Divider(color: Colors.white24),
                                        const SizedBox(height: 12),

                                       
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            _InfoTile(
                                              icon: Icons.water_drop,
                                              label: 'Humidity',
                                              value: '${w.humidity}%',
                                            ),
                                            _InfoTile(
                                              icon: Icons.air,
                                              label: 'Wind',
                                              value: '${w.windSpeed} m/s',
                                            ),
                                            _InfoTile(
                                              icon: Icons.thermostat,
                                              label: 'Feels Like',
                                              value: '${w.feelsLike.round()}°C',
                                            ),
                                          ],
                                        ),

                                        const SizedBox(height: 12),

                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            _InfoTile(
                                              icon: Icons.wb_twilight,
                                              label: 'Sunrise',
                                              value: DateFormatter.toTime(
                                                w.sunrise,
                                              ),
                                            ),
                                            _InfoTile(
                                              icon: Icons.nights_stay,
                                              label: 'Sunset',
                                              value: DateFormatter.toTime(
                                                w.sunset,
                                              ),
                                            ),
                                            _InfoTile(
                                              icon: Icons.compress,
                                              label: 'Pressure',
                                              value: '${w.pressure} hPa',
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 40),

                              GestureDetector(
                                onTap: _openForecast,
                                child: Column(
                                  children: [
                                    const Text(
                                      'Tap for Forecast',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    const SizedBox(height: 10),
                                    TweenAnimationBuilder(
                                      tween: Tween<double>(begin: 0, end: 10),
                                      duration: const Duration(
                                        milliseconds: 800,
                                      ),
                                      curve: Curves.easeInOut,
                                      builder: (context, value, child) {
                                        return Transform.translate(
                                          offset: Offset(0, value),
                                          child: child,
                                        );
                                      },
                                      child: const Icon(
                                        Icons.keyboard_arrow_up,
                                        color: Colors.white,
                                        size: 30,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 40),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

       
        return const SizedBox();
      },
    );
  }

  
  LinearGradient _gradientByCondition(String condition) {
    final c = condition.toLowerCase();
    if (c.contains('clear') || c.contains('sunny')) {
      return const LinearGradient(
        colors: [Color(0xffF7971E), Color(0xffFFD200)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }
    if (c.contains('rain') || c.contains('drizzle')) {
      return const LinearGradient(
        colors: [Color(0xff373B44), Color(0xff4286f4)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }
    if (c.contains('snow')) {
      return const LinearGradient(
        colors: [Color(0xffE0EAFC), Color(0xffCFDEF3)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }
    if (c.contains('thunder') || c.contains('storm')) {
      return const LinearGradient(
        colors: [Color(0xff0F0C29), Color(0xff302B63)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }
    
    return const LinearGradient(
      colors: [Color(0xff4facfe), Color(0xff00f2fe), Color(0xff667eea)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }
}


class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }
}


class LanguageCubit extends Cubit<Locale> {
  LanguageCubit() : super(const Locale('en'));

  void changeLanguage(String language) {
    switch (language) {
      case 'Nepali':
        emit(const Locale('ne'));
        break;

      case 'Hindi':
        emit(const Locale('hi'));
        break;

      default:
        emit(const Locale('en'));
    }
  }
}