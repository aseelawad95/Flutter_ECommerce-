import 'package:kashop/features/domain/entities/checkout_entity.dart';

class CheckoutModel {
  final int? orderId;
  final String? stripeUrl;

  const CheckoutModel({this.orderId, this.stripeUrl});

  factory CheckoutModel.fromJson(Map<String, dynamic> json) {
    return CheckoutModel(
      orderId: json['orderId'] as int?,
      stripeUrl: json['stripeUrl'] as String?,
    );
  }

  CheckoutEntity toEntity() =>
      CheckoutEntity(orderId: orderId, stripeUrl: stripeUrl);
}