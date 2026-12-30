import 'package:dartz/dartz.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/data/models/verify_code_model.dart';
import 'package:kashop/features/domain/repository/auth/auth_repo.dart';
import 'package:kashop/service_locator.dart';


class VerifyCodeUseCase implements UseCase<Either, VerifyCodeModel> {

  @override
  Future<Either> call({VerifyCodeModel ? param}) async {
    return sl<AuthRepository>().verifyCode(param!);
  }
  
}