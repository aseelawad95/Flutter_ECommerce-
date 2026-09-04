import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/domain/entities/cart.dart';
import 'package:kashop/features/domain/repository/cart/cart_repo.dart';
import 'package:kashop/service_locator.dart';

class CartItemUseCase implements UseCase<Either<Failure, List<CartItem>>, void> {
  @override
  Future<Either<Failure, List<CartItem>>> call({void param}) async {
    return sl<CartRepository>().getCarts();
  }
}