import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/data/source/product_api_service.dart';
import 'package:kashop/features/domain/entities/product.dart';
import 'package:kashop/features/domain/entities/product_details.dart';
import 'package:kashop/features/domain/repository/product/product_repo.dart';

class ProductRepositoryImpl extends ProductRepository {
  final ProductApiService apiService;

  ProductRepositoryImpl(this.apiService);

  @override
  Future<Either<Failure, List<Product>>> getAllProducts() async {
    final result = await apiService.getAllProducts();

    return result.fold(
      (failure) => Left(failure),
      (productModels) {
        final products = productModels.map((model) => model.toEntity()).toList();
        return Right(products);
      },
    );
  }

 @override
  Future<Either<Failure, ProductDetail>> getProductById(int  id) async {
    final result = await apiService.getProductById(id);
    return result.fold(
      (failure) => Left(failure),
      (model) => Right(model.toEntity()),
    );
  }
}
