import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/data/models/profile_model.dart';
import 'package:kashop/features/domain/entities/user.dart';


abstract class ProfileRepository {
     Future<Either<Failure, User>> getUserById(String userId);
     Future<Either<Failure, UserModel>> editUser(String userId, UserModel user);

}
