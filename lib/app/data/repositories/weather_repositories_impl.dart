import 'package:dartz/dartz.dart';
import 'package:weather_app/app/core/errors/exception.dart';
import 'package:weather_app/app/core/errors/failures.dart';
import 'package:weather_app/app/core/network/network_info.dart';
import 'package:weather_app/app/data/datasources/weather_local_datasources.dart';
import 'package:weather_app/app/data/datasources/weather_remote_datasources.dart';
import 'package:weather_app/domain/entities/forecast_entites.dart';
import 'package:weather_app/domain/entities/weather_entites.dart';
import 'package:weather_app/domain/repositories/weather_repository.dart';


class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remote;
  final WeatherLocalDataSource local;
  final NetworkInfo networkInfo;

  WeatherRepositoryImpl({
    required this.remote,
    required this.local,
    required this.networkInfo,
  });

  @override
  Future<Either<Failures, WeatherEntity>> getCurrentWeatherByCoords(
    double lat,
    double lon,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final model = await remote.getCurrentWeatherByCoords(lat, lon);
        await local.cacheWeather(model);
        return Right(
          WeatherEntity(
            cityName: model.cityName,
            country: model.country,
            temperature: model.temperature,
            feelsLike: model.feelsLike,
            tempMin: model.tempMin,
            tempMax: model.tempMax,
            humidity: model.humidity,
            windSpeed: model.windSpeed,
            pressure: model.pressure,
            visibility: model.visibility,
            condition: model.condition,
            description: model.description,
            iconCode: model.iconCode,
            sunrise: model.sunrise,
            sunset: model.sunset,
            lat: model.lat,
            lon: model.lon,
            dt: model.dt,
          ),
        );
      } on ServerException catch (e) {
        return Left(ServerFailures(message: e.message));
      }
    } else {
      try {
        final cached = await local.getCachedWeather();
        return Right(
          WeatherEntity(
            cityName: cached.cityName,
            country: cached.country,
            temperature: cached.temperature,
            feelsLike: cached.feelsLike,
            tempMin: cached.tempMin,
            tempMax: cached.tempMax,
            humidity: cached.humidity,
            windSpeed: cached.windSpeed,
            pressure: cached.pressure,
            visibility: cached.visibility,
            condition: cached.condition,
            description: cached.description,
            iconCode: cached.iconCode,
            sunrise: cached.sunrise,
            sunset: cached.sunset,
            lat: cached.lat,
            lon: cached.lon,
            dt: cached.dt,
          ),
        );
      } on CacheException catch (e) {
        return Left(CacheFailures(message: e.message));
      }
    }
  }

  @override
  Future<Either<Failures, WeatherEntity>> getCurrentWeatherByCity(
    String city,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final model = await remote.getCurrentWeatherByCity(city);
        await local.cacheWeather(model);
        await local.cacheCity(city);
        return Right(
          WeatherEntity(
            cityName: model.cityName,
            country: model.country,
            temperature: model.temperature,
            feelsLike: model.feelsLike,
            tempMin: model.tempMin,
            tempMax: model.tempMax,
            humidity: model.humidity,
            windSpeed: model.windSpeed,
            pressure: model.pressure,
            visibility: model.visibility,
            condition: model.condition,
            description: model.description,
            iconCode: model.iconCode,
            sunrise: model.sunrise,
            sunset: model.sunset,
            lat: model.lat,
            lon: model.lon,
            dt: model.dt,
          ),
        );
      } on ServerException catch (e) {
        return Left(ServerFailures(message: e.message));
      }
    } else {
      return const Left(ServerFailures(message: 'No internet connection'));
    }
  }

  @override
  Future<Either<Failures, ForecastEntity>> getForecastByCoords(
    double lat,
    double lon,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final model = await remote.getForecastByCoords(lat, lon);
        return Right(
          ForecastEntity(
            items: model.items
                .map(
                  (i) => ForecastItemEntity(
                    dt: i.dt,
                    temperature: i.temperature,
                    tempMin: i.tempMin,
                    tempMax: i.tempMax,
                    condition: i.condition,
                    description: i.description,
                    iconCode: i.iconCode,
                    humidity: i.humidity,
                    windSpeed: i.windSpeed,
                    pop: i.pop,
                  ),
                )
                .toList(),
          ),
        );
      } on ServerException catch (e) {
        return Left(ServerFailures(message: e.message));
      }
    } else {
      return const Left(ServerFailures(message: 'No internet connection'));
    }
  }

  @override
  Future<Either<Failures, ForecastEntity>> getForecastByCity(String city) async {
    if (await networkInfo.isConnected) {
      try {
        final model = await remote.getForecastByCity(city);
        return Right(
          ForecastEntity(
            items: model.items
                .map(
                  (i) => ForecastItemEntity(
                    dt: i.dt,
                    temperature: i.temperature,
                    tempMin: i.tempMin,
                    tempMax: i.tempMax,
                    condition: i.condition,
                    description: i.description,
                    iconCode: i.iconCode,
                    humidity: i.humidity,
                    windSpeed: i.windSpeed,
                    pop: i.pop,
                  ),
                )
                .toList(),
          ),
        );
      } on ServerException catch (e) {
        return Left(ServerFailures(message: e.message));
      }
    } else {
      return const Left(ServerFailures(message: 'No internet connection'));
    }
  }
}
