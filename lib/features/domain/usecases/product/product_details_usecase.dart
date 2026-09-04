import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/domain/entities/product_details.dart';
import 'package:kashop/features/domain/repository/product/product_repo.dart';
import 'package:kashop/service_locator.dart';

class ProductDetailsUseCase implements UseCase<Either<Failure, ProductDetail>, int > {
  @override
  Future<Either<Failure, ProductDetail>> call({int ? param}) async {
    return sl<ProductRepository>().getProductById(param!);
  }
}