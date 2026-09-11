import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kashop/features/domain/entities/toggle_favorite.dart';
import 'package:kashop/features/domain/usecases/favorite/add_favorite_usecase.dart';

part 'toggle_favorite_state.dart';

class ToggleFavoriteCubit extends Cubit<ToggleFavoriteState> {
  final ToggleFavoriteUseCase toggleFavoriteUseCase;

  ToggleFavoriteCubit(this.toggleFavoriteUseCase) : super(ToggleFavoriteInitial());

  Future<void> toggleFavorite(int id, String userId) async {
    emit(ToggleFavoriteLoading());

    final result = await toggleFavoriteUseCase.call(
      param: ToggleFavoriteParams(id: id, userId: userId),
    );

    result.fold(
      (failure) => emit(ToggleFavoriteError(failure.message.toString())),
      (isFavorited) => emit(ToggleFavoriteLoaded(isFavorited)),
    );
  }
}