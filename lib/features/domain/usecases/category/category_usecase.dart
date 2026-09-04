import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/domain/repository/category/category_repo.dart';
import 'package:kashop/service_locator.dart';

import '../../entities/category.dart';

class CategoryUseCase implements UseCase<Either<Failure, List<Category>>, void> {
  @override
  Future<Either<Failure, List<Category>>> call({void param}) async {
    return sl<CategoryRepository>().getAllCategories();
  }
}