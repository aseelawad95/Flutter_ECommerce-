import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';

import '../../entities/category.dart';

abstract class CategoryRepository {
    Future<Either<Failure, List<Category>>> getAllCategories();
}