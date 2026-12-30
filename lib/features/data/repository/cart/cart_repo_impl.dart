import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/data/models/add_to_cart.dart';
import 'package:kashop/features/data/source/cart_api_service.dart';
import 'package:kashop/features/domain/entities/cart.dart';
import 'package:kashop/features/domain/repository/cart/cart_repo.dart';

class CartRepositoryImpl extends CartRepository {
  final CartApiService cartApiService;

  CartRepositoryImpl(this.cartApiService);

  @override
  Future<Either<Failure, List<CartItem>>> getCarts() async {
    final result = await cartApiService.getCarts();

    return result.fold(
      (failure) => Left(failure),
      (productModels) {
        final products =
            productModels.map((model) => model.toEntity()).toList();
        return Right(products);
      },
    );
  }

  @override
  Future<Either<Failure, void>> addToCart(AddToCartModel request) {
    return cartApiService.addToCart(request);
  }

  @override
  Future<Either<Failure, void>> removeItem(int productId) {
    return cartApiService.removeItem(productId);
  }
}