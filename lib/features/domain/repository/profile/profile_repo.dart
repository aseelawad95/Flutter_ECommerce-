import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/domain/entities/profile.dart';


abstract class ProfileRepository {
     Future<Either<Failure, User>> getUserById(String userId);

}
