part of 'get_orders_cubit.dart';

abstract class GetOrdersState extends Equatable {
  const GetOrdersState();

  @override
  List<Object?> get props => [];
}

class GetOrdersInitial extends GetOrdersState {}


class GetOrdersLoading extends GetOrdersState {}

class GetOrdersLoaded extends GetOrdersState {
  final List<OrderEntity> orders;

  const GetOrdersLoaded(this.orders);

  @override
  List<Object?> get props => [orders];   
}

class GetOrdersError extends GetOrdersState {
  final String message;

  const GetOrdersError(this.message);

  @override
  List<Object?> get props => [message];   
}