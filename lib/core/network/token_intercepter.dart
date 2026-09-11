import 'package:dio/dio.dart';
import 'package:kashop/features/domain/repository/auth/auth_repo.dart';
import 'package:kashop/service_locator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TokenInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      final refreshResult = await sl<AuthRepository>().refreshToken();

      if (refreshResult.isRight()) {
        final prefs = await SharedPreferences.getInstance();
        final newToken = prefs.getString('token');

        // اعد إرسال نفس الـ request بالتوكن الجديد
        err.requestOptions.headers['Authorization'] = 'Bearer $newToken';
        final cloneReq = await Dio().fetch(err.requestOptions);
        return handler.resolve(cloneReq);
      } else {
        // فشل الـ refresh -> هون تعمل logout فعلياً
        // مثلاً: sl<AuthRepository>().logout();
        return handler.next(err);
      }
    }
    return handler.next(err);
  }
}