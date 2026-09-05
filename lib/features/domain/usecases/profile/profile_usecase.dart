import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/domain/entities/profile.dart';
import 'package:kashop/features/domain/repository/profile/profile_repo.dart';
import 'package:kashop/service_locator.dart';


class GetUserByIdUseCase implements UseCase<Either<Failure, User>, String> {
  @override
  Future<Either<Failure,User>> call({String? param}) async {
    return sl<ProfileRepository>().getUserById(param!);
  }
}