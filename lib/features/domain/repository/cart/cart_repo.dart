import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/domain/entities/add_to_cart_model.dart';
import 'package:kashop/features/domain/entities/cart.dart';


abstract class CartRepository {
    Future<Either<Failure, List<CartItem>>> getCarts();
    Future<Either<Failure, void>> addToCart(AddToCartModel request);
}