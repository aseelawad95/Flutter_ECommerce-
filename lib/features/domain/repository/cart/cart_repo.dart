import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/data/models/add_to_cart.dart';
import 'package:kashop/features/domain/entities/cart.dart';

abstract class CartRepository {
  Future<Either<Failure, List<CartItem>>> getCarts();
  Future<Either<Failure, void>> addToCart(AddToCartModel request);
  Future<Either<Failure, void>> removeItem(int productId);
  Future<Either<Failure, void>> updateQuantity(int productId, int count);
}