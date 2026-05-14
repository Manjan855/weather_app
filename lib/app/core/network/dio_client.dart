import 'package:dio/dio.dart';
import 'package:weather_app/app/core/constants/api_constant.dart';


class DioClient {
  static Dio get instance {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        queryParameters: {'appid': ApiConstants.apiKey, 'units': 'metric'},
      ),
    );

    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));

    return dio;
  }
}
