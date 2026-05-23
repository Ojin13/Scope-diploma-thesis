import 'package:dio/dio.dart';

class DioConfig {
  static Dio getDioInstance({List<Interceptor>? interceptors}) {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        contentType: 'application/json',
        headers: {'Accept': 'application/json'},
      ),
    );

    if (interceptors != null) {
      dio.interceptors.addAll(interceptors);
    }

    return dio;
  }
}
