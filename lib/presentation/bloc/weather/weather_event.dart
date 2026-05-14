import 'package:equatable/equatable.dart';

abstract class WeatherEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoadWeatherByLocation extends WeatherEvent {}

class LoadWeatherByCity extends WeatherEvent {
  final String city;
  LoadWeatherByCity(this.city);
  @override
  List<Object> get props => [city];
}

class RefreshWeather extends WeatherEvent {}
