  

import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/domain/entities/product.dart';
import 'package:kashop/features/domain/entities/product_details.dart';

abstract class ProductRepository {
    Future<Either<Failure, List<Product>>> getAllProducts();
      Future<Either<Failure, ProductDetail>> getProductById(int  id);

}