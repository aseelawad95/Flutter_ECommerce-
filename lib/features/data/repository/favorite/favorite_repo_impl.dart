

import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/data/source/favorite_api_service.dart';
import 'package:kashop/features/domain/entities/favorite_entity.dart';
import 'package:kashop/features/domain/repository/favorite/favorite_repo.dart';





class  FavoriteRepositoryImpl extends  FavoriteRepository {
   final  FavoriteApiService favoriteApiService;
    FavoriteRepositoryImpl(this.favoriteApiService);

   @override
  Future<Either<Failure, List<FavoriteEntity>>> getFavoritesByUserId(String userId) async {
    final result = await favoriteApiService.getFavoritesByUserId(userId);

    return result.fold(
      (failure) => Left(failure),
      (favoriteModel) {
        final favorites = favoriteModel.map((model) => model.toEntity()).toList();
        return Right(favorites);
      },
    );
  }

@override
  Future<Either<Failure, bool>> toggleFavorite(int id, String userId) async {
    return await favoriteApiService.toggleFavorite(id, userId);
  }
}
