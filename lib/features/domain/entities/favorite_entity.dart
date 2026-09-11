import 'package:equatable/equatable.dart';

class FavoriteEntity extends Equatable {
  final int id;
  final int productId;
  final String? productTitle;
  final String? productImageUrl;
  final double productPrice;
  final DateTime createdAt;

  const FavoriteEntity({
    required this.id,
    required this.productId,
    this.productTitle,
    this.productImageUrl,
    required this.productPrice,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        productId,
        productTitle,
        productImageUrl,
        productPrice,
        createdAt,
      ];
}