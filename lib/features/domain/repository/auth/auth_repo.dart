
import 'package:dartz/dartz.dart';
import 'package:kashop/features/data/models/login_req_params.dart';
import 'package:kashop/features/data/models/signup_req_params.dart';

abstract class AuthRepository {
  Future<Either> signup(SignupReqParams signupReq);
  Future<Either> signin(LoginReqParams loginReq);
  Future<Either<dynamic, dynamic>> refreshToken();
  // Future<bool> isLoggedIn();
  // Future<Either> getUser();
  // Future<Either> logout();
}