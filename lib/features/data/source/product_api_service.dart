import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kashop/core/constants/api_urls.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/network/dio_client.dart';
import 'package:kashop/features/data/models/paginated.dart';
import 'package:kashop/features/data/models/product_details_model.dart';
import 'package:kashop/features/data/models/product_model.dart';
import 'package:kashop/features/domain/entities/product_filter.dart';
import 'package:kashop/service_locator.dart';

abstract class ProductApiService {
  
   Future<Either<Failure, List<ProductModel>>> getAllProducts();
   Future<Either<Failure, ProductDetailModel>> getProductById(int  id);
   Future<Either<Failure, Paginated<ProductModel>>> searchProducts(
    ProductFilter filter,
  );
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

  @override
  Future<Either<Failure, Paginated<ProductModel>>> searchProducts(
    ProductFilter filter,
  ) async {
    try {
      final response = await sl<DioClient>().get(
        ApiUrls.products,
        queryParameters: _toQuery(filter),
      );

      final json = response.data as Map<String, dynamic>;

      final items = (json['data'] as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();

      return Right(
        Paginated<ProductModel>(
          items: items,
          totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
          page: (json['page'] as num?)?.toInt() ?? filter.page,
          limit: (json['limit'] as num?)?.toInt() ?? filter.limit,
        ),
      );
    } on DioException catch (e) {
      final data = e.response?.data;
      final message = data is Map ? data['message'] : null;
      return Left(ServerFailure(message?.toString() ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  
  Map<String, dynamic> _toQuery(ProductFilter f) {
    final search = f.search?.trim();
    return {
      if (search != null && search.isNotEmpty) 'Search': search,
      if (f.categoryId != null) 'CategoryId': f.categoryId,
      if (f.minPrice != null) 'MinPrice': f.minPrice,
      if (f.maxPrice != null) 'MaxPrice': f.maxPrice,
      if (f.minRate != null) 'MinRate': f.minRate,
      'Page': f.page,
      'Limit': f.limit,
    };
  }
  }

