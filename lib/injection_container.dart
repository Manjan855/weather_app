import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/app/core/network/dio_client.dart';
import 'package:weather_app/app/core/network/network_info.dart';
import 'package:weather_app/app/core/theme/themecubit.dart';
import 'package:weather_app/app/data/datasources/weather_local_datasources.dart';
import 'package:weather_app/app/data/datasources/weather_remote_datasources.dart';
import 'package:weather_app/app/data/repositories/weather_repositories_impl.dart';
import 'package:weather_app/presentation/bloc/forecast/forecast_cubit.dart';
import 'package:weather_app/presentation/bloc/weather/weather_block.dart';
import 'domain/repositories/weather_repository.dart';
import 'domain/usecases/get_current_weather.dart';
import 'domain/usecases/get_forecast.dart';

final sl = GetIt.instance; // sl = service locator

Future<void> init() async {
  // sl.registerFactory(() => ForecastCubit(getForecastByCoords: sl()));
  sl.registerLazySingleton<ThemeCubit>(
    () => ThemeCubit(sl<SharedPreferences>()),
  );
  sl.registerFactory(() => ForecastCubit(getForecastByCoords: sl()));
  // BLoC
  sl.registerFactory(() => WeatherBloc(getByCoords: sl(), getByCity: sl()));

  // Use Cases
  sl.registerLazySingleton(() => GetCurrentWeatherByCoords(sl()));
  sl.registerLazySingleton(() => GetCurrentWeatherByCity(sl()));
  sl.registerLazySingleton(() => GetForecastByCoords(sl()));

  // Repository
  sl.registerLazySingleton<WeatherRepository>(
    () => WeatherRepositoryImpl(remote: sl(), local: sl(), networkInfo: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<WeatherRemoteDataSource>(
    () => WeatherRemoteDataSourceImpl(dio: sl()),
  );
  sl.registerLazySingleton<WeatherLocalDataSource>(
    () => WeatherLocalDataSourceImpl(prefs: sl()),
  );

  // Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  sl.registerLazySingleton<Dio>(() => DioClient.instance);
  sl.registerLazySingleton(() => Connectivity());

  // External
  // final sharedPrefs = await SharedPreferences.getInstance();
  // sl.registerLazySingleton(() => sharedPrefs);
  final prefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(prefs);
}
