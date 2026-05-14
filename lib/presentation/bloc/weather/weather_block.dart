import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:weather_app/app/core/utils/location_helper.dart';
import 'package:weather_app/domain/usecases/get_current_weather.dart';


import 'weather_event.dart';
import 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetCurrentWeatherByCoords getByCoords;
  final GetCurrentWeatherByCity getByCity;

  WeatherBloc({required this.getByCoords, required this.getByCity})
    : super(WeatherInitial()) {
    on<LoadWeatherByLocation>(_onLoadByLocation);
    on<LoadWeatherByCity>(_onLoadByCity);
    on<RefreshWeather>((event, emit) => add(LoadWeatherByLocation()));
  }

  Future<void> _onLoadByLocation(
    LoadWeatherByLocation event,
    Emitter emit,
  ) async {
    emit(WeatherLoading());
    try {
      final position = await LocationHelper.getCurrentPosition();
      final result = await getByCoords(position.latitude, position.longitude);
      result.fold(
        (failure) => emit(WeatherError(failure.message)),
        (weather) => emit(WeatherLoaded(weather)),
      );
    } catch (e) {
      emit(WeatherError(e.toString()));
    }
  }

  Future<void> _onLoadByCity(LoadWeatherByCity event, Emitter emit) async {
    emit(WeatherLoading());
    final result = await getByCity(event.city);
    result.fold(
      (failure) => emit(WeatherError(failure.message)),
      (weather) => emit(WeatherLoaded(weather)),
    );
  }
}
