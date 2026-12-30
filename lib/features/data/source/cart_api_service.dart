import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kashop/core/constants/api_urls.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/network/dio_client.dart';
import 'package:kashop/features/data/models/add_to_cart.dart';
import 'package:kashop/features/data/models/cart_model.dart';
import 'package:kashop/service_locator.dart';

abstract class CartApiService {
  Future<Either<Failure, List<CartItemModel>>> getCarts();
  Future<Either<Failure, void>> addToCart(AddToCartModel request);
  Future<Either<Failure, void>> removeItem(int productId);
}

class CartApiServiceImpl extends CartApiService {
  @override
  Future<Either<Failure, List<CartItemModel>>> getCarts() async {
    try {
      final response = await sl<DioClient>().get(ApiUrls.getCarts);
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

  @override
  Future<Either<Failure, void>> addToCart(AddToCartModel request) async {
    try {
      await sl<DioClient>().post(
        ApiUrls.addToCart,
        data: request.toJson(),
      );

      return const Right(null);
    } on DioException catch (e) {
      print('🔴 Add to cart response data: ${e.response?.data}');
      print('🔴 Request body sent: ${request.toJson()}');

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

  @override
  Future<Either<Failure, void>> removeItem(int productId) async {
    try {
      await sl<DioClient>().delete('${ApiUrls.getCarts}/$productId');

      return const Right(null);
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