import 'package:dartz/dartz.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:kashop/core/errors/server_failure.dart';

class StripePaymentService {
  const StripePaymentService();

  Future<Either<Failure, Unit>> pay({required String clientSecret}) async {
    try {
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'ShopEase',
        ),
      );

      await Stripe.instance.presentPaymentSheet();

      return const Right(unit);
    } on StripeException catch (e) {
      final message = e.error.code == FailureCode.Canceled
          ? 'تم إلغاء الدفع.'
          : e.error.localizedMessage ?? 'فشلت عملية الدفع.';
      return Left(ServerFailure(message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}