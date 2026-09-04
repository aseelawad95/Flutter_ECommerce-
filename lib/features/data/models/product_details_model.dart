import 'package:kashop/features/domain/entities/product_details.dart';
import 'package:kashop/features/domain/entities/review.dart';

class ProductDetailModel {
  final int id;
  final String? userCreated;
  final String name;
  final double price;
  final int quantity;
  final String mainImage;
  final List<String> subImages;
  final List<ReviewModel> reviews;
  final String description;

  ProductDetailModel({
    required this.id,
    this.userCreated,
    required this.name,
    required this.price,
    required this.quantity,
    required this.mainImage,
    required this.subImages,
    required this.reviews,
    required this.description,
  });

  factory ProductDetailModel.fromJson(Map<String, dynamic> json) {
    return ProductDetailModel(
      id: json['id'] as int,
      userCreated: json['userCreated'],
      name: json['name'] ?? '',
      price: (json['price'] as num).toDouble(),
      quantity: json['quantity'] as int,
      mainImage: json['mainImage'] ?? '',
      subImages: (json['subImages'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      reviews: (json['reviews'] as List<dynamic>? ?? [])
          .map((e) => ReviewModel.fromJson(e))
          .toList(),
      description: json['description'] ?? '',
    );
  }

  ProductDetail toEntity() {
    return ProductDetail(
      id: id,
      userCreated: userCreated,
      name: name,
      price: price,
      quantity: quantity,
      mainImage: mainImage,
      subImages: subImages,
      reviews: reviews.map((r) => r.toEntity()).toList(),
      description: description,
    );
  }
}

class ReviewModel {
  final int id;
  final String? comment;
  final double? rating;

  ReviewModel({
    required this.id,
    this.comment,
    this.rating,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'] as int,
      comment: json['comment'],
      rating: json['rating'] != null ? (json['rating'] as num).toDouble() : null,
    );
  }

  Review toEntity() {
    return Review(
      id: id,
      comment: comment,
      rating: rating,
    );
  }
}