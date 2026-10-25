import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kashop/core/constants/api_urls.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/network/dio_client.dart';
import 'package:kashop/features/data/models/product_details_model.dart';
import 'package:kashop/features/data/models/product_model.dart';
import 'package:kashop/service_locator.dart';

abstract class ProductApiService {
  
   Future<Either<Failure, List<ProductModel>>> getAllProducts();
   Future<Either<Failure, ProductDetailModel>> getProductById(int  id);
} 

class ProductApiServiceImpl extends ProductApiService {
 
   @override
  Future<Either<Failure, List<ProductModel>>> getAllProducts() async {
     try {
      final response = await sl<DioClient>().get(ApiUrls.products,
      );

     final List<ProductModel> products = (response.data['data'] as List)
    .map((json) => ProductModel.fromJson(json))
    .toList();

      return Right(products);
    } on DioException catch (e) {
      return Left(ServerFailure(e.response?.data['message'] ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  
  }
  
 @override
  Future<Either<Failure, ProductDetailModel>> getProductById(int  id) async {
    try {
      final response = await sl<DioClient>().get('${ApiUrls.products}/$id');
      final product = ProductDetailModel.fromJson(response.data);
      return Right(product);
    } on DioException catch (e) {
      return Left(ServerFailure(e.response?.data['message'] ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
  }

