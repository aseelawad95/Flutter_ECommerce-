import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/data/models/profile_model.dart';
import 'package:kashop/features/domain/repository/profile/profile_repo.dart';
import 'package:kashop/service_locator.dart';


class EditUserUseCase implements UseCase<Either<Failure, UserModel>, Map<String, dynamic>> {
  @override
  Future<Either<Failure, UserModel>> call({Map<String, dynamic>? param}) async {
    final userId = param?['userId'] as String;
    final user = param?['user'] as UserModel;
    return sl<ProfileRepository>().editUser(userId, user);
  }
}