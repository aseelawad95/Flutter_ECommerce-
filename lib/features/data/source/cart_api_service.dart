import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kashop/core/constants/api_urls.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/network/dio_client.dart';
import 'package:kashop/features/data/models/cart_model.dart';
import 'package:kashop/service_locator.dart';

abstract class CartApiService {
  Future<Either<Failure, List<CartItemModel>>> getCarts();
}

class CartApiServiceImpl extends CartApiService {
  @override
  Future<Either<Failure, List<CartItemModel>>> getCarts() async {
    try {
      final response = await sl<DioClient>().get(ApiUrls.getCarts);
      print("res:${response}");
      final List<CartItemModel> carts = (response.data as List)
          .map((json) => CartItemModel.fromJson(json))
          .toList();

      return Right(carts);
    } on DioException catch (e) {
      final data = e.response?.data;

      String errorMessage = 'Unknown error';

      if (data is Map<String, dynamic>) {
        errorMessage = data['message'] ?? 'Unknown error';
      } else if (data is String) {
        errorMessage = data;
      } else if (data is List && data.isNotEmpty) {
        errorMessage = data.first.toString();
      }

      return Left(ServerFailure(errorMessage));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
