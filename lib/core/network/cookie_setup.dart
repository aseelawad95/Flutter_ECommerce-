import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:path_provider/path_provider.dart';

late final PersistCookieJar cookieJar;

Future<void> initCookieJar() async {
  final dir = await getApplicationSupportDirectory();
  cookieJar = PersistCookieJar(storage: FileStorage('${dir.path}/.cookies/'));
}

void addCookies(Dio dio) => dio.interceptors.add(CookieManager(cookieJar));