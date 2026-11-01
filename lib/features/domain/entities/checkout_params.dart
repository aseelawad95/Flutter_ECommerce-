import 'package:kashop/features/domain/entities/payment_method.dart';

class CheckoutParams {
  final String street;
  final String city;
  final PaymentMethod paymentMethod;
  final String idempotencyKey;

  const CheckoutParams({
    required this.street,
    required this.city,
    required this.paymentMethod,
    required this.idempotencyKey,
  });
}