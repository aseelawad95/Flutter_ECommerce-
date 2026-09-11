
import 'package:kashop/features/domain/entities/product.dart';

class ProductModel {
  final int id;
  final String name;
  final String image;
  final double price;
  final int quantity;
  final bool isFavourite;

  ProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
    required this.isFavourite
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['mainImage'] ?? '',   
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      quantity: json['quantity'] ?? 0,
      isFavourite: json['isFavourite'] ?? false
    );
  }

  // Convert ProductModel into JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'mainImage': image,
      'price': price,
      'quantity': quantity,
      "isFavourite" : isFavourite
    };
  }

  // Convert ProductModel to Entity
  Product toEntity() {
    return Product(
      id: id,
      name: name,
      image: image,
      price: price, description: '',
      isFavourite: isFavourite
    );
  }
}