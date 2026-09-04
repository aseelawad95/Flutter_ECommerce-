// lib/domain/entities/order.dart
import 'package:kashop/features/domain/entities/order_method.dart';
import 'package:kashop/features/domain/entities/order_status.dart';

class OrderEntity {
  final int id;
  final String city;
  final String street;
  final String phoneNumber;
  final double amountPaid;
  final OrderStatus orderStatus;
  final PaymentMethod paymentMethod;
  final DateTime orderDate;

  OrderEntity({
    required this.id,
    required this.city,
    required this.street,
    required this.phoneNumber,
    required this.amountPaid,
    required this.orderStatus,
    required this.paymentMethod,
    required this.orderDate,
  });
}