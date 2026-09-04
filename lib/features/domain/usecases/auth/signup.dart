import 'package:dartz/dartz.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/data/models/signup_req_params.dart';
import 'package:kashop/features/domain/repository/auth/auth_repo.dart';
import 'package:kashop/service_locator.dart';

class SignUpUseCase implements UseCase<Either, SignupReqParams> {

  @override
  Future<Either> call({SignupReqParams ? param}) async {
    return sl<AuthRepository>().signup(param!);
  }
  
}