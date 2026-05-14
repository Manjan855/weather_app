import 'package:dio/dio.dart';
import 'package:weather_app/app/core/constants/api_constant.dart';
import 'package:weather_app/app/core/errors/exception.dart';
import 'package:weather_app/app/data/models/current_weather_model.dart';
import 'package:weather_app/app/data/models/forecast_model.dart';



abstract class WeatherRemoteDataSource {
  Future<CurrentWeatherModel> getCurrentWeatherByCoords(double lat, double lon);
  Future<CurrentWeatherModel> getCurrentWeatherByCity(String city);
  Future<ForecastModel> getForecastByCoords(double lat, double lon);
  Future<ForecastModel> getForecastByCity(String city);
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final Dio dio;
  WeatherRemoteDataSourceImpl({required this.dio});

  @override
  Future<CurrentWeatherModel> getCurrentWeatherByCoords(
    double lat,
    double lon,
  ) async {
    try {
      final response = await dio.get(
        ApiConstants.currentWeather,
        queryParameters: {'lat': lat, 'lon': lon},
      );
      return CurrentWeatherModel.fromJson(response.data);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<CurrentWeatherModel> getCurrentWeatherByCity(String city) async {
    try {
      final response = await dio.get(
        ApiConstants.currentWeather,
        queryParameters: {'q': city},
      );
      return CurrentWeatherModel.fromJson(response.data);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<ForecastModel> getForecastByCoords(double lat, double lon) async {
    try {
      final response = await dio.get(
        ApiConstants.forecast,
        queryParameters: {'lat': lat, 'lon': lon, 'cnt': 40},
      );
      return ForecastModel.fromJson(response.data);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<ForecastModel> getForecastByCity(String city) async {
    try {
      final response = await dio.get(
        ApiConstants.forecast,
        queryParameters: {'q': city, 'cnt': 40},
      );
      return ForecastModel.fromJson(response.data);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
