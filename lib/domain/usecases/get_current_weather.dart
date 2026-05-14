import 'package:dartz/dartz.dart';
import 'package:weather_app/app/core/errors/failures.dart';
import 'package:weather_app/domain/entities/weather_entites.dart';

import '../repositories/weather_repository.dart';

class GetCurrentWeatherByCoords {
  final WeatherRepository repository;
  GetCurrentWeatherByCoords(this.repository);

  Future<Either<Failures, WeatherEntity>> call(double lat, double lon) {
    return repository.getCurrentWeatherByCoords(lat, lon);
  }
}

class GetCurrentWeatherByCity {
  final WeatherRepository repository;
  GetCurrentWeatherByCity(this.repository);

  Future<Either<Failures, WeatherEntity>> call(String city) {
    return repository.getCurrentWeatherByCity(city);
  }
}
