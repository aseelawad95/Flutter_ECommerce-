
import 'package:kashop/features/domain/entities/cart.dart';

class CartItemModel {
  final int productId;
  final String productName;
  final String productImage;
  final double price;
  final double discount;
  final int count;
  final double subTotal;

  CartItemModel({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.price,
    required this.discount,
    required this.count,
    required this.subTotal,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      productId: json['productId'] ?? 0,
      productName: json['productName'] ?? '',
      productImage: json['productImage'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      discount: (json['discount'] ?? 0).toDouble(),
      count: json['count'] ?? 0,
      subTotal: (json['subTotal'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'price': price,
      'discount': discount,
      'count': count,
      'subTotal': subTotal,
    };
  }

  CartItem toEntity() {
    return CartItem(
      productId: productId,
      productName: productName,
      productImage: productImage,
      price: price,
      discount: discount,
      count: count,
      subTotal: subTotal,
    );
  }
}