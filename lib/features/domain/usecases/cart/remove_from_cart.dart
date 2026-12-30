import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/domain/repository/cart/cart_repo.dart';
import 'package:kashop/service_locator.dart';

class RemoveCartItemUseCase implements UseCase<Either<Failure, void>, int> {
  @override
  Future<Either<Failure, void>> call({int? param}) async {
    return sl<CartRepository>().removeItem(param!);
  }
}