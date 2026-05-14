import 'package:dartz/dartz.dart';
import 'package:weather_app/app/core/errors/failures.dart';
import 'package:weather_app/domain/entities/forecast_entites.dart';

import '../repositories/weather_repository.dart';

class GetForecastByCoords {
  final WeatherRepository repository;
  GetForecastByCoords(this.repository);

  Future<Either<Failures, ForecastEntity>> call(double lat, double lon) {
    return repository.getForecastByCoords(lat, lon);
  }
}
