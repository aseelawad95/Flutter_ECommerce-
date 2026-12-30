import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kashop/core/constants/api_urls.dart';
import 'package:kashop/core/helper_function/shared_prefs.dart';
import 'package:kashop/core/network/dio_client.dart';
import 'package:kashop/features/data/models/login_req_params.dart';
import 'package:kashop/features/data/models/send_sode_model.dart';
import 'package:kashop/features/data/models/signup_req_params.dart';
import 'package:kashop/features/data/models/verify_code_model.dart';
import 'package:kashop/service_locator.dart';

abstract class AuthApiService {

  Future<Either> signup(SignupReqParams signupReq);
  // Future<Either> getUser();
  Future<Either> signin(LoginReqParams loginReq);
  Future<Either> refreshToken(String oldToken);
   Future<Either> sendCode(SendCodeModel sendCode);
  Future<Either> verifyCode(VerifyCodeModel verifyCode);
} 


class AuthApiServiceImpl extends AuthApiService {
  
  @override
  Future<Either<dynamic, dynamic>> signin(LoginReqParams loginReq) async {
    try {
     var response = await sl<DioClient>().post(
        ApiUrls.login,
        data: loginReq.toMap()
      );

      return Right(response);

    } on DioException catch(e) {
      return Left(e.response!.data['message']);
    }
  }
  
  @override
  Future<Either<dynamic, dynamic>> signup(SignupReqParams signupReq) async {
   try {
     var response = await sl<DioClient>().post(
        ApiUrls.register,
        data: signupReq.toMap()
      );

      return Right(response);

    } on DioException catch(e) {
      return Left(e.response!.data['message']);
    }
  }
@override
Future<Either> refreshToken(String refreshToken) async {
  try {
    final response = await Dio().post(
      ApiUrls.refreshToken,
      data: {'refreshToken': refreshToken},
    );

    print('✅ Refresh response: ${response.data}');

    final newAccessToken = response.data['accessToken'];
    final newRefreshToken = response.data['refreshToken'];

    if (newAccessToken != null && newRefreshToken != null) {
      await SharedPrefsHelper.instance.setString('accessToken', newAccessToken);
      await SharedPrefsHelper.instance.setString('refreshToken', newRefreshToken);
    }

    return Right(response);
  } on DioException catch (e) {
    print('❌ Refresh error status: ${e.response?.statusCode}');
    print('❌ Refresh error data: ${e.response?.data}');
    return Left(e.response?.data ?? e.message ?? 'Refresh token failed');
  }
}


@override
  Future<Either> sendCode(SendCodeModel sendCode) =>
      _post(ApiUrls.sendCode, sendCode.toMap());

  @override
  Future<Either> verifyCode(VerifyCodeModel verifyCode) =>
      _post(ApiUrls.verifyCode, verifyCode.toMap());

  Future<Either> _post(String url, Object data) async {
    try {
      final response = await sl<DioClient>().post(url, data: data);
      return Right(response);
    } on DioException catch (e) {
      print('Server response (${e.response?.statusCode}): ${e.response?.data}'); 
      final body = e.response?.data;
      final message = body is Map ? body['message'] : null;
      return Left(message?.toString() ?? 'Connection error, please try again');
    }
  }

}


