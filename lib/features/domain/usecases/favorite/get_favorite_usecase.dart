import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/domain/entities/favorite_entity.dart';
import 'package:kashop/features/domain/repository/favorite/favorite_repo.dart';
import 'package:kashop/service_locator.dart';


class GetFavoritesByUserIdUseCase implements UseCase<Either<Failure, List<FavoriteEntity>>, String> {
  @override
  Future<Either<Failure, List<FavoriteEntity>>> call({String? param}) async {
    return sl<FavoriteRepository>().getFavoritesByUserId(param!);
  }
}