import 'package:equatable/equatable.dart';
import 'package:weather_app/domain/entities/forecast_entites.dart';

abstract class ForecastState1 extends Equatable{}
abstract class ForecastState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ForecastInitial extends ForecastState {}

class ForecastLoading extends ForecastState {}

class ForecastLoaded extends ForecastState {
  final ForecastEntity forecast;
  ForecastLoaded(this.forecast);
  @override
  List<Object?> get props => [forecast];
}

class ForecastError extends ForecastState {
  final String message;
  ForecastError(this.message);
  @override
  List<Object?> get props => [message];
}
