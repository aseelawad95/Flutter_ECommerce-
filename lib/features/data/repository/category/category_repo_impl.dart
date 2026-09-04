import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/data/source/category_api_service.dart';
import 'package:kashop/features/domain/repository/category/category_repo.dart';

import '../../../domain/entities/category.dart';


class CategoryRepositoryImpl extends CategoryRepository {
   final CategoryApiService categoryApiService;
    CategoryRepositoryImpl(this.categoryApiService);

  @override
  Future<Either<Failure, List<Category>>> getAllCategories() async {
   
  final result = await categoryApiService.getAllCategories();
  
   return result.fold(
      (failure) => Left(failure),
      (categoryModels) {
        final categories = categoryModels.map((model) => model.toEntity()).toList();
        return Right(categories); 
      },
    );
  }


}
