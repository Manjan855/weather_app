import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/app/core/errors/exception.dart';

import '../models/current_weather_model.dart';

const String cachedWeatherKey = 'CACHED_WEATHER';
const String cachedCityKey = 'CACHED_CITY';

abstract class WeatherLocalDataSource {
  Future<CurrentWeatherModel> getCachedWeather();
  Future<void> cacheWeather(CurrentWeatherModel weather);
  Future<String> getLastSearchedCity();
  Future<void> cacheCity(String city);
}

class WeatherLocalDataSourceImpl implements WeatherLocalDataSource {
  final SharedPreferences prefs;
  WeatherLocalDataSourceImpl({required this.prefs});

  @override
  Future<CurrentWeatherModel> getCachedWeather() async {
    final json = prefs.getString(cachedWeatherKey);
    if (json != null) {
      return CurrentWeatherModel.fromJson(jsonDecode(json));
    }
    throw CacheException(message: 'No cached weather found');
  }

  @override
  Future<void> cacheWeather(CurrentWeatherModel weather) async {
    // Simple cache — store essential fields
    await prefs.setString(
      cachedWeatherKey,
      jsonEncode({
        'name': weather.cityName,
        'sys': {
          'country': weather.country,
          'sunrise': weather.sunrise,
          'sunset': weather.sunset,
        },
        'main': {
          'temp': weather.temperature,
          'feels_like': weather.feelsLike,
          'temp_min': weather.tempMin,
          'temp_max': weather.tempMax,
          'humidity': weather.humidity,
          'pressure': weather.pressure,
        },
        'wind': {'speed': weather.windSpeed},
        'visibility': weather.visibility,
        'weather': [
          {
            'main': weather.condition,
            'description': weather.description,
            'icon': weather.iconCode,
          },
        ],
        'coord': {'lat': weather.lat, 'lon': weather.lon},
        'dt': weather.dt,
      }),
    );
  }

  @override
  Future<String> getLastSearchedCity() async {
    final city = prefs.getString(cachedCityKey);
    if (city != null) return city;
    throw CacheException(message: 'No cached city');
  }

  @override
  Future<void> cacheCity(String city) async {
    await prefs.setString(cachedCityKey, city);
  }
}
