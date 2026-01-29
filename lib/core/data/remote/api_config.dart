import 'package:aurora/core/data/remote/logger_interceptor.dart';
import 'package:aurora/core/data/remote/retry_interceptor.dart';
import 'package:aurora/core/environment/env.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ApiConfig {
  static String get _baseUrl => Env.apiUrl;

  final options = BaseOptions(
    connectTimeout: const Duration(minutes: 1),
    validateStatus: (status) => status != null && status >= 200 && status < 300,
    baseUrl: _baseUrl,
  );

  Dio get unauthorizedDio {
    final dio = Dio(options);
    dio.interceptors.add(LoggerInterceptor());
    return dio;
  }

  Dio get dio {
    final dio = Dio(options);
    dio.interceptors
      ..add(LoggerInterceptor())
      ..add(retryInterceptor(dio));
    return dio;
  }
}
