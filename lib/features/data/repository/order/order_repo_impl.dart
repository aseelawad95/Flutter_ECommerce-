import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/data/source/order_api_service.dart';
import 'package:kashop/features/domain/entities/order.dart';
import 'package:kashop/features/domain/repository/order/order_repo.dart';



class OrderRepositoryImpl extends OrderRepository {
   final OrderApiService orderApiService;
    OrderRepositoryImpl(this.orderApiService);

  @override
  Future<Either<Failure, List<OrderEntity>>> getAllOrders() async {
   
  final result = await orderApiService.getAllOrders();
  
   return result.fold(
      (failure) => Left(failure),
      (orderModels) {
        final orders = orderModels.map((model) => model.toEntity()).toList();
        return Right(orders); 
      },
    );
  }


}
