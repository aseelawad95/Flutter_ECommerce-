import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;

  AuthInterceptor(this.dio);

  static String get _refreshUrl =>
      '${dotenv.env['BASE_HOST']}/api/Account/RefreshToken';

  static void Function()? onSessionExpired;

  static Future<String?>? _refreshing;

  bool _isAuthPath(String path) {
    final p = path.toLowerCase();
    return p.contains('/account/login') ||
        p.contains('/account/register') ||
        p.contains('/account/google') ||
        p.contains('/account/refreshtoken');
  }

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    print('ERROR ${err.requestOptions.path}\n'
        'SENT: ${err.requestOptions.data}\n'
        'RESPONSE: ${err.response?.data}');

    final request = err.requestOptions;

    if (err.response?.statusCode != 401 ||
        _isAuthPath(request.path) ||
        request.extra['retried'] == true) {
      return handler.next(err);
    }

    final prefs = await SharedPreferences.getInstance();
    final currentToken = prefs.getString('token');
    if (currentToken == null) return handler.next(err);

    final String? newToken =
        request.headers['Authorization'] != 'Bearer $currentToken'
            ? currentToken
            : await (_refreshing ??=
                _refreshToken().whenComplete(() => _refreshing = null));

    if (newToken == null) return handler.next(err);

    request.extra['retried'] = true;
    request.headers['Authorization'] = 'Bearer $newToken';

    final data = request.data;
    if (data is FormData) request.data = data.clone();

    try {
      handler.resolve(await dio.fetch(request));
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  Future<String?> _refreshToken() async {
    final prefs = await SharedPreferences.getInstance();

    try {
      final response = await dio.post(_refreshUrl);

      final String? newToken = response.data['accessToken'];
      if (newToken == null) return null;

      await prefs.setString('token', newToken);
      return newToken;
    } on DioException catch (e) {
      if ([400, 401, 403].contains(e.response?.statusCode)) {
        await prefs.remove('token');
        onSessionExpired?.call();
      }
      return null;
    }
  }
}