import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/domain/entities/checkout_entity.dart';
import 'package:kashop/features/domain/entities/checkout_params.dart';
import 'package:kashop/features/domain/repository/checkout/checkout_repo.dart';
import 'package:kashop/service_locator.dart';

class CheckoutUseCase
    implements UseCase<Either<Failure, CheckoutEntity>, CheckoutParams> {
  @override
  Future<Either<Failure, CheckoutEntity>> call({CheckoutParams? param}) async {
    return sl<CheckoutRepository>().checkout(param!);
  }
}