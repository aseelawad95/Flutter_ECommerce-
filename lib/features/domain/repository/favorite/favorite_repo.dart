import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/domain/entities/favorite_entity.dart';

abstract class FavoriteRepository {
     Future<Either<Failure, List<FavoriteEntity>>> getFavoritesByUserId(String userId);
      Future<Either<Failure, bool>> toggleFavorite(int id, String userId);

}
