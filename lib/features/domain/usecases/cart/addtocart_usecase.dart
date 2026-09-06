import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/domain/entities/add_to_cart_model.dart';
import 'package:kashop/features/domain/repository/cart/cart_repo.dart';
import 'package:kashop/service_locator.dart';

class AddToCartUseCase implements UseCase<Either<Failure, void>, AddToCartModel> {
  @override
  Future<Either<Failure, void>> call({AddToCartModel? param}) async {
    return sl<CartRepository>().addToCart(param!);
  }
}