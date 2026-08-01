import 'package:dartz/dartz.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/data/models/login_req_params.dart';
import 'package:kashop/domain/repository/auth/auth_repo.dart';
import 'package:kashop/service_locator.dart';

class LoginUseCase implements UseCase<Either, LoginReqParams> {

  @override
  Future<Either> call({LoginReqParams ? param}) async {
    return sl<AuthRepository>().signin(param!);
  }
  
}