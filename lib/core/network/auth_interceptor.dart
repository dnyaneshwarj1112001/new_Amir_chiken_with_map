import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthInterceptor extends Interceptor {
  final SharedPreferences sharedPreferences;
  final Function() onSessionExpired; // Callback to trigger logout

  AuthInterceptor({
    required this.sharedPreferences,
    required this.onSessionExpired,
  });

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    final token = sharedPreferences.getString('auth_token');

    // 1. If token is missing/empty on protected routes, stop early
    if (token == null || token.isEmpty) {
      if (!options.path.contains('/login') &&
          !options.path.contains('/verify-otp')) {
        onSessionExpired();
        return handler.reject(
          DioException(
            requestOptions: options,
            error: 'Session expired: No token found',
            type: DioExceptionType.cancel,
          ),
        );
      }
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // 2. If backend returns 401 Unauthorized (invalid or expired token)
    if (err.response?.statusCode == 401) {
      onSessionExpired();
    }
    handler.next(err);
  }
}
