import 'package:equatable/equatable.dart';

class CartItem extends Equatable {
  final int productId;
  final String productName;
  final String productImage;
  final double price;
  final double discount;
   int count;
   double subTotal;

   CartItem({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.price,
    required this.discount,
     this.count = 1,
     this.subTotal = 0.0,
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