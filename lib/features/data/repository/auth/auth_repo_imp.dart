import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kashop/features/data/models/login_req_params.dart';
import 'package:kashop/features/data/models/signup_req_params.dart';
import 'package:kashop/features/data/source/auth_api_service.dart';
import 'package:kashop/features/domain/repository/auth/auth_repo.dart';
import 'package:kashop/service_locator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepositoryImpl extends AuthRepository {
  @override
  Future<Either<dynamic, dynamic>> signin(LoginReqParams loginReq) async {
    final Either result = await sl<AuthApiService>().signin(loginReq);

    if (result.isLeft()) {
      return Left(result.swap().getOrElse(() => 'Unknown error'));
    }

    final Response? response = result.getOrElse(() => null) as Response?;
    if (response == null) {
      return Left('Empty response from API');
    }
    try {
      final token = response.data['accessToken'];

      if (token == null) {
        return Left('Token not found in response');
      }

      try {
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token);
      } catch (e) {
        print('SharedPreferences error: $e');
      }
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }

  @override
  Future<Either<dynamic, dynamic>> signup(SignupReqParams signupReq) async {
    final Either result = await sl<AuthApiService>().signup(signupReq);

    if (result.isLeft()) {
      return Left(result.swap().getOrElse(() => 'Unknown error'));
    }

    final Response? response = result.getOrElse(() => null) as Response?;
    if (response == null) {
      return Left('Empty response from API');
    }
    try {
      final token = response.data['accessToken'];

      if (token == null) {
        return Left('Token not found in response');
      }

      try {
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token);
      } catch (e) {
        print('SharedPreferences error: $e');
      }
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}
