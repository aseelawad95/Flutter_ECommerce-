// lib/data/models/order_model.dart
import 'package:kashop/features/domain/entities/order.dart';
import 'package:kashop/features/domain/entities/order_method.dart';
import 'package:kashop/features/domain/entities/order_status.dart';

class OrderModel {
  final int id;
  final String city;
  final String street;
  final String phoneNumber;
  final double amountPaid;
  final OrderStatus orderStatus;
  final PaymentMethod paymentMethod; 
  final DateTime orderDate;

  OrderModel({
    required this.id,
    required this.city,
    required this.street,
    required this.phoneNumber,
    required this.amountPaid,
    required this.orderStatus,
    required this.paymentMethod,
    required this.orderDate,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as int,
      city: json['city'] as String,
      street: json['street'] as String,
      phoneNumber: json['phoneNumber'] as String,
      amountPaid: (json['amountPaid'] as num).toDouble(),
      orderStatus: OrderStatus.fromValue(json['orderStatus'] as int),
      paymentMethod: PaymentMethod.fromValue(json['paymentMethod'] as int), 
      orderDate: DateTime.parse(json['orderDate'] as String),
    );
  }

  OrderEntity toEntity() {
    return OrderEntity(
      id: id,
      city: city,
      street: street,
      phoneNumber: phoneNumber,
      amountPaid: amountPaid,
      orderStatus: orderStatus,
      paymentMethod: paymentMethod,
      orderDate: orderDate,
    );
  }
}