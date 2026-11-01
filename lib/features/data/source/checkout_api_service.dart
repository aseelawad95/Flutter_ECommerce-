import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:kashop/core/constants/api_urls.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/network/dio_client.dart';
import 'package:kashop/features/data/models/checkout_model.dart';
import 'package:kashop/features/data/models/checkout_request_model.dart';
import 'package:kashop/service_locator.dart';

abstract class CheckoutApiService {
  Future<Either<Failure, CheckoutModel>> checkout(CheckoutRequestModel request);
}

class CheckoutApiServiceImp extends CheckoutApiService {
  @override
  Future<Either<Failure, CheckoutModel>> checkout(
    CheckoutRequestModel request,
  ) async {
    try {
      final response = await sl<DioClient>().post(
        ApiUrls.checkouts,
        data: request.toJson(),
      );

      debugPrint('Checkout response: ${response.data}');

      final body = response.data;
      final Map<String, dynamic> data =
          body is Map<String, dynamic> && body['data'] is Map<String, dynamic>
              ? body['data'] as Map<String, dynamic>
              : body is Map<String, dynamic>
                  ? body
                  : <String, dynamic>{};

      return Right(CheckoutModel.fromJson(data));
    } on DioException catch (e) {
      final errorData = e.response?.data;
      return Left(
        ServerFailure(
          errorData is Map && errorData['message'] != null
              ? errorData['message'].toString()
              : 'Unknown error',
        ),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}