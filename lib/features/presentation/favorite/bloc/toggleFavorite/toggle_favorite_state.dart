part of 'toggle_favorite_cubit.dart';

abstract class ToggleFavoriteState extends Equatable {
  const ToggleFavoriteState();

  @override
  List<Object?> get props => [];
}

class ToggleFavoriteInitial extends ToggleFavoriteState {}

class ToggleFavoriteLoading extends ToggleFavoriteState {}

class ToggleFavoriteLoaded extends ToggleFavoriteState {
  final bool isFavorited;

  const ToggleFavoriteLoaded(this.isFavorited);

  @override
  List<Object?> get props => [isFavorited];
}

class ToggleFavoriteError extends ToggleFavoriteState {
  final String message;

  const ToggleFavoriteError(this.message);

  @override
  List<Object?> get props => [message];
}