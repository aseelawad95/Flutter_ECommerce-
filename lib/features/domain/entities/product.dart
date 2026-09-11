import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String name;
  final String description;
  final String image;
  final double price;
  final bool isFavourite;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.price, required this.isFavourite,
  });

  @override
  List<Object?> get props => [id, name, description, image, price];
}
