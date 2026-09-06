

import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/data/models/profile_model.dart';
import 'package:kashop/features/data/source/profile_api_service.dart';
import 'package:kashop/features/domain/entities/user.dart';
import 'package:kashop/features/domain/repository/profile/profile_repo.dart';





class  UserRepositoryImpl extends  ProfileRepository {
   final  ProfileApiService profileApiService;
    UserRepositoryImpl(this.profileApiService);

   @override
  Future<Either<Failure, User>> getUserById(String userId) async {
    final result = await profileApiService.getUserById(userId);

    return result.fold(
      (failure) => Left(failure),
      (userModel) {
        return Right(userModel.toEntity());
      },
    );
  }

  @override
  Future<Either<Failure, UserModel>> editUser(String userId, UserModel user) {
    return profileApiService.editUser(userId, user);
  }


}
