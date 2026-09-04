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

class OrderApiServiceImp extends OrderApiService{
  @override
  Future<Either<Failure, List<OrderModel>>> getAllOrders() async {
   try {
      final response = await sl<DioClient>().get(ApiUrls.orders);

     final List<OrderModel> orders = (response.data['data'] as List)
    .map((json) => OrderModel.fromJson(json))
    .toList();

      return Right(orders);
    } on DioException catch (e) {
      return Left(ServerFailure(e.response?.data['message'] ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  
  }

}