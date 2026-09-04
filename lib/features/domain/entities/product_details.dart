import 'package:kashop/features/domain/entities/review.dart';

class ProductDetail {
  final int id;
  final String? userCreated;
  final String name;
  final double price;
  final int quantity;
  final String mainImage;
  final List<String> subImages;
  final List<Review> reviews;
  final String description;

  ProductDetail({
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
}

