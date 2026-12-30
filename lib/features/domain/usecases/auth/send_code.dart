import 'package:dartz/dartz.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/data/models/send_sode_model.dart';
import 'package:kashop/features/domain/repository/auth/auth_repo.dart';
import 'package:kashop/service_locator.dart';


class SendCodeUseCase implements UseCase<Either, SendCodeModel> {

  @override
  Future<Either> call({SendCodeModel ? param}) async {
    return sl<AuthRepository>().sendCode(param!);
  }
  
}