import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kashop/core/constants/api_urls.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/network/dio_client.dart';
import 'package:kashop/features/data/models/order_model.dart';
import 'package:kashop/service_locator.dart';

abstract class OrderApiService {
  Future<Either<Failure, List<OrderModel>>> getAllOrders();
}

class OrderApiServiceImp extends OrderApiService {
  @override
  Future<Either<Failure, List<OrderModel>>> getAllOrders() async {
    try {
      final response = await sl<DioClient>().get(ApiUrls.orders);
      final body = response.data;

      final List list = body is List ? body : body['data'] as List;

      final orders = list.map((json) => OrderModel.fromJson(json)).toList();

      return Right(orders);
    } on DioException catch (e) {
      final data = e.response?.data;
      final message = data is Map ? data['message']?.toString() : null;
      return Left(ServerFailure(message ?? e.message ?? 'Unknown error'));
    } catch (e, s) {
      print('getAllOrders error: $e\n$s');
      return Left(ServerFailure(e.toString()));
    }
  }
}