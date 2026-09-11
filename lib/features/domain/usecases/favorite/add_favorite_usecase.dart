import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/domain/entities/toggle_favorite.dart';
import 'package:kashop/features/domain/repository/favorite/favorite_repo.dart';
import 'package:kashop/service_locator.dart';

class ToggleFavoriteUseCase implements UseCase<Either<Failure, bool>, ToggleFavoriteParams> {
  @override
  Future<Either<Failure, bool>> call({ToggleFavoriteParams? param}) async {
    return sl<FavoriteRepository>().toggleFavorite(param!.id, param!.userId);
  }
}