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
  Future<Either<Failure, void>> updateQuantity(int productId, int count);
}

class CartApiServiceImpl extends CartApiService {
  @override
  Future<Either<Failure, List<CartItemModel>>> getCarts() async {
    try {
      final response = await sl<DioClient>().get(ApiUrls.getCarts);
      final carts = (response.data as List)
          .map((json) => CartItemModel.fromJson(json))
          .toList();

      return Right(carts);
    } on DioException catch (e) {
      return Left(_failure(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> addToCart(AddToCartModel request) async {
    try {
      await sl<DioClient>().post(ApiUrls.addToCart, data: request.toJson());
      return const Right(null);
    } on DioException catch (e) {
      return Left(_failure(e));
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
      return Left(_failure(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateQuantity(int productId, int count) async {
    try {
      await sl<DioClient>().patch(
        '${ApiUrls.getCarts}/$productId',
        data: {'Count': count},
      );
      return const Right(null);
    } on DioException catch (e) {
      return Left(_failure(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  ServerFailure _failure(DioException e) {
    final data = e.response?.data;
    var message = 'Unknown error';

    if (data is Map<String, dynamic>) {
      message = data['message'] ?? message;
    } else if (data is String && data.isNotEmpty) {
      message = data;
    } else if (data is List && data.isNotEmpty) {
      message = data.first.toString();
    }

    return ServerFailure(message);
  }
}