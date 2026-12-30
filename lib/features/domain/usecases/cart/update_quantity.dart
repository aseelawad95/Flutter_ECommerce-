import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/domain/repository/cart/cart_repo.dart';
import 'package:kashop/service_locator.dart';

typedef UpdateQuantityParams = ({int productId, int count});

class UpdateQuantityUseCase
    implements UseCase<Either<Failure, void>, UpdateQuantityParams> {
  @override
  Future<Either<Failure, void>> call({UpdateQuantityParams? param}) {
    return sl<CartRepository>().updateQuantity(param!.productId, param.count);
  }
}