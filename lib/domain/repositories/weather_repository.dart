import 'package:dartz/dartz.dart';
import 'package:weather_app/app/core/errors/failures.dart';
import 'package:weather_app/domain/entities/forecast_entites.dart';
import 'package:weather_app/domain/entities/weather_entites.dart';


abstract class WeatherRepository {
  Future<Either<Failures, WeatherEntity>> getCurrentWeatherByCoords(
    double lat,
    double lon,
  );
  Future<Either<Failures, WeatherEntity>> getCurrentWeatherByCity(String city);
  Future<Either<Failures, ForecastEntity>> getForecastByCoords(
    double lat,
    double lon,
  );
  Future<Either<Failures, ForecastEntity>> getForecastByCity(String city);
}
