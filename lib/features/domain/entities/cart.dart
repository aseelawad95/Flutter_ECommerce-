import 'package:equatable/equatable.dart';

class CartItem extends Equatable {
  final int productId;
  final String productName;
  final String productImage;
  final double price;
  final double discount;
  final int count;
  final double subTotal;

  const CartItem({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.price,
    required this.discount,
    required this.count,
    required this.subTotal,
  });

  @override
  List<Object?> get props => [
        productId,
        productName,
        productImage,
        price,
        discount,
        count,
        subTotal,
      ];
}