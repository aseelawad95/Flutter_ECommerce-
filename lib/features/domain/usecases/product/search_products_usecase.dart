import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/data/models/paginated.dart';
import 'package:kashop/features/domain/entities/product.dart';
import 'package:kashop/features/domain/entities/product_filter.dart';
import 'package:kashop/features/domain/repository/product/product_repo.dart';
import 'package:kashop/service_locator.dart';

class SearchProductsUseCase
    implements UseCase<Either<Failure, Paginated<Product>>, ProductFilter> {
  @override
  Future<Either<Failure, Paginated<Product>>> call({ProductFilter? param}) {
    return sl<ProductRepository>().searchProducts(
      param ?? const ProductFilter(),
    );
  }
}