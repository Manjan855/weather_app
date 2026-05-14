import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/domain/usecases/get_forecast.dart';
import 'forecast_state.dart';

class ForecastCubit extends Cubit<ForecastState> {
  final GetForecastByCoords getForecastByCoords;

  ForecastCubit({required this.getForecastByCoords}) : super(ForecastInitial());

  Future<void> loadForecast(double lat, double lon) async {
    emit(ForecastLoading());
    final result = await getForecastByCoords(lat, lon);
    result.fold(
      (failure) => emit(ForecastError(failure.message)),
      (forecast) => emit(ForecastLoaded(forecast)),
    );
  }
}
