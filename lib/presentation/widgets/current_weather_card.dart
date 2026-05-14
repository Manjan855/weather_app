import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:weather_app/app/core/constants/app_text_styles.dart';
import 'package:weather_app/app/core/utils/weather_icon_mapper.dart';
import 'package:weather_app/domain/entities/weather_entites.dart';

class CurrentWeatherCard extends StatelessWidget {
  final WeatherEntity weather;
  const CurrentWeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '${weather.cityName}, ${weather.country}',
          style: AppTextStyles.cityName,
        ),
        const SizedBox(height: 8),

        CachedNetworkImage(
          imageUrl: WeatherIconMapper.getIconUrl(
            WeatherIconMapper.getAnimation(weather.condition),
          ),
          width: 180,
          height: 180,
          placeholder: (context, url) => const CircularProgressIndicator(),
          errorWidget: (context, url, error) =>
              const Icon(Icons.cloud, size: 180),
        ),
        Text(
          '${weather.temperature.round()}°C',
          style: AppTextStyles.temperature,
        ),
        Text(weather.description.toUpperCase(), style: AppTextStyles.condition),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _InfoTile('Humidity', '${weather.humidity}'),
            _InfoTile('Wind', '${weather.windSpeed} m/s'),
            _InfoTile('Feels Like', '${weather.feelsLike.round()}°C'),
          ],
        ),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;
  const _InfoTile(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }
}
