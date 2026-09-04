import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';

import '../../entities/order.dart';

abstract class OrderRepository {
    Future<Either<Failure, List<OrderEntity>>> getAllOrders();
}