import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kashop/features/domain/entities/order.dart';
import 'package:kashop/features/domain/entities/order_status.dart';
import 'package:kashop/features/domain/usecases/order/order_usecase.dart';

part 'get_orders_state.dart';

class GetOrdersCubit extends Cubit<GetOrdersState> {
  final GetOrdersUseCase getOrdersUseCase;

  GetOrdersCubit(this.getOrdersUseCase) : super(GetOrdersInitial());

  List<OrderEntity> _allOrders = [];
  OrderStatus? selectedStatus;
  String _query = '';

  Future<void> getAllOrders() async {
    emit(GetOrdersLoading());

    final result = await getOrdersUseCase.call();
    if (isClosed) return;

    result.fold(
      (failure) => emit(GetOrdersError(failure.message.toString())),
      (orders) {
        _allOrders = orders;
        _applyFilters();
      },
    );
  }

  void search(String query) {
    _query = query.trim().replaceAll('#', '');
    if (state is GetOrdersLoaded) _applyFilters();
  }

  void filterByStatus(OrderStatus? status) {
    selectedStatus = status;
    if (state is GetOrdersLoaded) _applyFilters();
  }

  void _applyFilters() {
    final filtered = _allOrders.where((order) {
      final matchesStatus =
          selectedStatus == null || order.orderStatus == selectedStatus;
      final matchesQuery = order.id.toString().contains(_query);
      return matchesStatus && matchesQuery;
    }).toList();

    emit(GetOrdersLoaded(filtered));
  }
}