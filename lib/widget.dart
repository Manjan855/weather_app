import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lottie/lottie.dart';
import 'package:weather_app/app/core/utils/date_formatter.dart';
import 'package:weather_app/app/core/utils/weather_icon_mapper.dart';
import 'package:weather_app/domain/entities/forecast_entites.dart';
import 'package:weather_app/presentation/bloc/forecast/forecast_cubit.dart';
import 'package:weather_app/presentation/bloc/forecast/forecast_state.dart';

// ─────────────────────────────────────────────
// HOURLY FORECAST WIDGET (next 12 hours)
// ─────────────────────────────────────────────
Widget hourlyForecast() {
  return BlocBuilder<ForecastCubit, ForecastState>(
    builder: (context, state) {
      if (state is ForecastLoading) return _HourlyShimmer();
      if (state is ForecastError) {
        return Center(
          child: Text(
            state.message,
            style: const TextStyle(color: Colors.white70),
          ),
        );
      }
      if (state is ForecastLoaded) {
        // API gives 3-hour intervals — take first 12 items = next 36 hours
        final hourlyItems = state.forecast.items.take(12).toList();
        return _HourlyList(items: hourlyItems);
      }
      return const SizedBox();
    },
  );
}

// ─────────────────────────────────────────────
// WEEKLY FORECAST WIDGET (next 7 days)
// ─────────────────────────────────────────────
Widget weeklyForecast() {
  return BlocBuilder<ForecastCubit, ForecastState>(
    builder: (context, state) {
      if (state is ForecastLoading) return _WeeklyShimmer();
      if (state is ForecastError) {
        return Center(
          child: Text(
            state.message,
            style: const TextStyle(color: Colors.white70),
          ),
        );
      }
      if (state is ForecastLoaded) {
        // Group by day — pick 1 item per day (noon reading)
        final dailyItems = _getDailyItems(state.forecast.items);
        return _WeeklyList(items: dailyItems);
      }
      return const SizedBox();
    },
  );
}

// ─────────────────────────────────────────────
// HELPER: Pick one reading per day (closest to noon)
// ─────────────────────────────────────────────
List<ForecastItemEntity> _getDailyItems(List<ForecastItemEntity> items) {
  final Map<String, ForecastItemEntity> dayMap = {};

  for (final item in items) {
    final date = DateTime.fromMillisecondsSinceEpoch(item.dt * 1000);
    final dayKey = '${date.year}-${date.month}-${date.day}';

    if (!dayMap.containsKey(dayKey)) {
      dayMap[dayKey] = item;
    } else {
      // Prefer reading closest to 12:00 PM
      final existing = DateTime.fromMillisecondsSinceEpoch(
        dayMap[dayKey]!.dt * 1000,
      );
      final existingDiff = (existing.hour - 12).abs();
      final newDiff = (date.hour - 12).abs();
      if (newDiff < existingDiff) {
        dayMap[dayKey] = item;
      }
    }
  }

  return dayMap.values.take(7).toList();
}

// ─────────────────────────────────────────────
// HOURLY LIST UI
// ─────────────────────────────────────────────
class _HourlyList extends StatelessWidget {
  final List<ForecastItemEntity> items;
  const _HourlyList({required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 8, bottom: 10),
          child: Text(
            'Hourly Forecast',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 130,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              final time = DateFormatter.toTime(item.dt);
              final temp = item.temperature.round();
              final animPath = WeatherIconMapper.getAnimation(item.condition);
              final pop = (item.pop * 100).round(); // rain chance %

              return Container(
                width: 85,
                margin: const EdgeInsets.symmetric(horizontal: 6),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Time
                    Text(
                      time,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // Lottie animation
                    Lottie.asset(
                      animPath,
                      width: 36,
                      height: 36,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.cloud,
                        color: Colors.white70,
                        size: 28,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // Temperature
                    Text(
                      '$temp°C',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    // Rain chance (only show if > 0%)
                    if (pop > 0)
                      Text(
                        '💧$pop%',
                        style: const TextStyle(
                          color: Colors.lightBlueAccent,
                          fontSize: 10,
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// WEEKLY LIST UI
// ─────────────────────────────────────────────
class _WeeklyList extends StatelessWidget {
  final List<ForecastItemEntity> items;
  const _WeeklyList({required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 8, bottom: 10),
          child: Text(
            '7-Day Forecast',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ListView.builder(
          itemCount: items.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final item = items[index];
            final day = DateFormatter.toDayName(item.dt); // "Monday"
            final date = DateFormatter.toFullDate(item.dt); // "May 11, 2026"
            final tempMax = item.tempMax.round();
            final tempMin = item.tempMin.round();
            final animPath = WeatherIconMapper.getAnimation(item.condition);
            final pop = (item.pop * 100).round();

            return Container(
              margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
              ),
              child: Row(
                children: [
                  // Day name + date
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          day,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          date,
                          style: const TextStyle(
                            color: Colors.white60,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Rain chance
                  if (pop > 0)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Text(
                        '💧$pop%',
                        style: const TextStyle(
                          color: Colors.lightBlueAccent,
                          fontSize: 11,
                        ),
                      ),
                    ),

                  // Lottie icon
                  Lottie.asset(
                    animPath,
                    width: 40,
                    height: 40,
                    errorBuilder: (_, _, _) => const Icon(
                      Icons.cloud,
                      color: Colors.white70,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Min / Max temp
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '$tempMax°C',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        '$tempMin°C',
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// SHIMMER PLACEHOLDERS (while loading)
// ─────────────────────────────────────────────
class _HourlyShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 6,
        itemBuilder: (_, _) => Container(
          width: 85,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}

class _WeeklyShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        5,
        (_) => Container(
          height: 60,
          margin: const EdgeInsets.symmetric(vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
