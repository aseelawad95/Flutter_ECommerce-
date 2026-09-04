import 'package:kashop/features/domain/entities/review.dart';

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