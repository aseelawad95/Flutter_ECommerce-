import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kashop/core/constants/api_urls.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/network/dio_client.dart';
import 'package:kashop/features/data/models/category_model.dart';
import 'package:kashop/service_locator.dart';

abstract class CategoryApiService {
Future<Either<Failure, List<CategoryModel>>> getAllCategories();
}

class CateygoryApiServiceImp extends CategoryApiService{
  @override
  Future<Either<Failure, List<CategoryModel>>> getAllCategories() async {
   try {
      final response = await sl<DioClient>().get(ApiUrls.categories);

     final List<CategoryModel> categories = (response.data['data'] as List)
    .map((json) => CategoryModel.fromJson(json))
    .toList();

      return Right(categories);
    } on DioException catch (e) {
      return Left(ServerFailure(e.response?.data['message'] ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  
  }

}