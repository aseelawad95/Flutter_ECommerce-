import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/data/models/checkout_request_model.dart';
import 'package:kashop/features/data/source/checkout_api_service.dart';
import 'package:kashop/features/domain/entities/checkout_entity.dart';
import 'package:kashop/features/domain/entities/checkout_params.dart';
import 'package:kashop/features/domain/repository/checkout/checkout_repo.dart';

class CheckoutRepositoryImpl extends CheckoutRepository {
  final CheckoutApiService checkoutApiService;

  CheckoutRepositoryImpl(this.checkoutApiService);

  @override
  Future<Either<Failure, CheckoutEntity>> checkout(
    CheckoutParams params,
  ) async {
    final result = await checkoutApiService.checkout(
      CheckoutRequestModel.fromParams(params),
    );

    return result.fold(
      (failure) => Left(failure),
      (model) => Right(model.toEntity()),
    );
  }
}