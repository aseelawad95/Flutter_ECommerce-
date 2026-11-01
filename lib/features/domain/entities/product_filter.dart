import 'package:equatable/equatable.dart';

class ProductFilter extends Equatable {
  final String? search;
  final int? categoryId;
  final double? minPrice;
  final double? maxPrice;
  final int? minRate;
  final int page;
  final int limit;

  const ProductFilter({
    this.search,
    this.categoryId,
    this.minPrice,
    this.maxPrice,
    this.minRate,
    this.page = 1,
    this.limit = 10,
  });

  ProductFilter copyWith({
    String? search,
    int? categoryId,
    double? minPrice,
    double? maxPrice,
    int? minRate,
    int? page,
    int? limit,
    bool clearSearch = false,
    bool clearCategory = false,
    bool clearMinPrice = false,
    bool clearMaxPrice = false,
    bool clearMinRate = false,
  }) {
    return ProductFilter(
      search: clearSearch ? null : (search ?? this.search),
      categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
      minPrice: clearMinPrice ? null : (minPrice ?? this.minPrice),
      maxPrice: clearMaxPrice ? null : (maxPrice ?? this.maxPrice),
      minRate: clearMinRate ? null : (minRate ?? this.minRate),
      page: page ?? this.page,
      limit: limit ?? this.limit,
    );
  }

  @override
  List<Object?> get props =>
      [search, categoryId, minPrice, maxPrice, minRate, page, limit];
}