import 'package:equatable/equatable.dart';

class ForecastItemEntity extends Equatable {
  final int dt;
  final double temperature;
  final double tempMin;
  final double tempMax;
  final String condition;
  final String description;
  final String iconCode;
  final int humidity;
  final double windSpeed;
  final double pop;

  const ForecastItemEntity({
    required this.dt,
    required this.temperature,
    required this.tempMin,
    required this.tempMax,
    required this.condition,
    required this.description,
    required this.iconCode,
    required this.humidity,
    required this.windSpeed,
    required this.pop,
  });

  @override
  List<Object> get props => [dt, temperature];
}

class ForecastEntity extends Equatable {
  final List<ForecastItemEntity> items;
  const ForecastEntity({required this.items});

  @override
  List<Object> get props => [items];
}
