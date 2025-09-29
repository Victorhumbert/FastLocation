import 'package:dio/dio.dart';

class HttpConfig {
  static const String baseUrl = 'https://viacep.com.br/ws';
  static const int timeoutInSeconds = 30;

  static Dio get instance {
    final dio = Dio();
    
    dio.options.baseUrl = baseUrl;
    dio.options.connectTimeout = timeoutInSeconds * 1000; // milliseconds
    dio.options.receiveTimeout = timeoutInSeconds * 1000; // milliseconds
    dio.options.sendTimeout = timeoutInSeconds * 1000; // milliseconds
    
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
        requestHeader: false,
        responseHeader: false,
      ),
    );
    
    return dio;
  }
}