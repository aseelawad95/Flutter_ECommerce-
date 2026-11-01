import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/domain/entities/checkout_entity.dart';
import 'package:kashop/features/domain/entities/checkout_params.dart';

abstract class CheckoutRepository {
  Future<Either<Failure, CheckoutEntity>> checkout(CheckoutParams params);
}