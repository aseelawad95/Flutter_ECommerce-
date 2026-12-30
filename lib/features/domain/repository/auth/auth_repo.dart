
import 'package:dartz/dartz.dart';
import 'package:kashop/features/data/models/login_req_params.dart';
import 'package:kashop/features/data/models/send_sode_model.dart';
import 'package:kashop/features/data/models/signup_req_params.dart';
import 'package:kashop/features/data/models/verify_code_model.dart';

abstract class AuthRepository {
  Future<Either> signup(SignupReqParams signupReq);
  Future<Either> signin(LoginReqParams loginReq);
  Future<Either<dynamic, dynamic>> refreshToken();
   Future<Either> verifyCode(VerifyCodeModel sendCode);
   Future<Either> sendCode(SendCodeModel sendCode);
  // Future<Either> signinWithGoogle();
  // Future<bool> isLoggedIn();
  // Future<Either> getUser();
  // Future<Either> logout();
}