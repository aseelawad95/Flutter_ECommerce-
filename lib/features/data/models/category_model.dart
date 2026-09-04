import 'package:kashop/features/domain/entities/category.dart';

class CategoryModel {
  final int id;
  final String name;
  final String image;

  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['category_id'] ?? 0,      
      name: json['name'] ?? '',
      image: json['mainImage'] ?? '',      
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'category_id': id,
      'name': name,
      'mainImage': image,
    };
  }

  Category toEntity() {
    return Category(
      id: id,
      name: name,
      image: image,
    );
  }
}