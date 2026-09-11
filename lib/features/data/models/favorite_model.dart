import 'package:kashop/features/domain/entities/favorite_entity.dart';

class FavoriteModel {
  final int id;
  final int productId;
  final String? productTitle;
  final String? productImageUrl;
  final double productPrice;
  final DateTime createdAt;

  FavoriteModel({
    required this.id,
    required this.productId,
    this.productTitle,
    this.productImageUrl,
    required this.productPrice,
    required this.createdAt,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return FavoriteModel(
      id: json['id'] ?? 0,
      productId: json['productId'] ?? 0,
      productTitle: json['productTitle'],
      productImageUrl: json['productImageUrl'],
      productPrice: (json['productPrice'] ?? 0).toDouble(),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'productTitle': productTitle,
      'productImageUrl': productImageUrl,
      'productPrice': productPrice,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  FavoriteEntity toEntity() {
    return FavoriteEntity(
      id: id,
      productId: productId,
      productTitle: productTitle,
      productImageUrl: productImageUrl,
      productPrice: productPrice,
      createdAt: createdAt,
    );
  }
}
