import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;

  AuthInterceptor(this.dio);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    print('🔑 Token from prefs: $token');
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
      print('✅ Authorization header added');
    } else {
      print('❌ No token found - request going without auth');
    }

    handler.next(options);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      try {
        print('🔄 Token expired, trying refresh...');

        final refreshResponse = await dio.post(
          'https://kashopk-proj.runasp.net/api/Account/RefreshToken',
        );

        final String? newToken = refreshResponse.data['accessToken'];

        if (newToken != null) {
          final SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', newToken);
          print('✅ Token refreshed successfully');

          final RequestOptions retryOptions = err.requestOptions;
          retryOptions.headers['Authorization'] = 'Bearer $newToken';

          final retryResponse = await dio.fetch(retryOptions);
          return handler.resolve(retryResponse);
        }
      } catch (e) {
        if (e is DioException) {
          print('❌ Refresh token failed: ${e.response?.data}');
        } else {
          print('❌ Refresh token failed: $e');
        }
      }
    }

    handler.next(err);
  }
}