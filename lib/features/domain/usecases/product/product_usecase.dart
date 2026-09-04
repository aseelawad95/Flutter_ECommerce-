import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/domain/entities/product.dart';
import 'package:kashop/features/domain/repository/product/product_repo.dart';
import 'package:kashop/service_locator.dart';

class ProductUseCase implements UseCase<Either<Failure, List<Product>>, void> {
  @override
  Future<Either<Failure, List<Product>>> call({void param}) async {
    return sl<ProductRepository>().getAllProducts();
  }
}