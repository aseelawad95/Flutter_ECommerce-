import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kashop/features/domain/entities/order.dart';
import 'package:kashop/features/domain/usecases/order/order_usecase.dart';

part 'get_orders_state.dart';

class GetOrdersCubit extends Cubit<GetOrdersState> {
  
    final GetOrdersUseCase getOrdersUseCase;

  GetOrdersCubit(this.getOrdersUseCase) : super(GetOrdersInitial());

  Future<void> getAllOrders() async {
    emit(GetOrdersLoading());

    final result = await getOrdersUseCase.call();

    result.fold(
      (failure) => emit(GetOrdersError(failure.message.toString())),
      (orders) => emit(GetOrdersLoaded(orders)),
    );
  }
}
