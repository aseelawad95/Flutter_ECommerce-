part of 'getcart_cubit.dart';

abstract class GetcartState extends Equatable {
  const GetcartState();

  @override
  List<Object> get props => [];
}

class GetcartInitial extends GetcartState {}

class CartsLoading extends GetcartState {}

class CartsLoaded extends GetcartState {
  final List<CartItem> carts;

  const CartsLoaded(this.carts);

  @override
  List<Object> get props => [carts];
}

class CartsError extends GetcartState {
  final String message;

  const CartsError(this.message);

  @override
  List<Object> get props => [message];
}