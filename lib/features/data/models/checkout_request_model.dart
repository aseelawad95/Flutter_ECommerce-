import 'package:kashop/features/domain/entities/checkout_params.dart';

class CheckoutRequestModel {
  final String street;
  final String city;
  final int paymentMethod;
  final String idempotencyKey;

  const CheckoutRequestModel({
    required this.street,
    required this.city,
    required this.paymentMethod,
    required this.idempotencyKey,
  });

  factory CheckoutRequestModel.fromParams(CheckoutParams params) {
    return CheckoutRequestModel(
      street: params.street,
      city: params.city,
      paymentMethod: params.paymentMethod.value,
      idempotencyKey: params.idempotencyKey,
    );
  }

  Map<String, dynamic> toJson() => {
        "Street": street,
        "City": city,
        "paymentMethod": paymentMethod,
        "IdempotencyKey": idempotencyKey,
      };
}