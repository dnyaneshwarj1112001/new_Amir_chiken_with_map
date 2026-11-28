import 'dart:io';
import 'package:dio/dio.dart';

class DioClient {
  DioClient._();

  static final String _host = Platform.isAndroid ? '10.0.2.2' : '127.0.0.1';
  // static const String _host = "192.168.1.5";

  static final Dio _dio = _createDio();

  static Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'http://$_host:8000/api/',
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 60),
        sendTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
      ),
    );

    return dio;
  }

  static Dio get dio => _dio;
}
