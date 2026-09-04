import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/domain/entities/order.dart';
import 'package:kashop/features/domain/repository/order/order_repo.dart';
import 'package:kashop/service_locator.dart';


class GetOrdersUseCase implements UseCase<Either<Failure, List<OrderEntity>>, void> {
  @override
  Future<Either<Failure, List<OrderEntity>>> call({void param}) async {
    return sl<OrderRepository>().getAllOrders();
  }
}