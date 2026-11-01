import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kashop/features/domain/entities/product.dart';
import 'package:kashop/features/domain/entities/product_filter.dart';
import 'package:kashop/features/domain/usecases/product/search_products_usecase.dart';

part 'search_products_cubit.dart';


abstract class ProductSearchState extends Equatable {
  const ProductSearchState();

  @override
  List<Object?> get props => [];
}

class ProductSearchInitial extends ProductSearchState {
  const ProductSearchInitial();
}

class ProductSearchLoading extends ProductSearchState {
  const ProductSearchLoading();
}

class ProductSearchLoaded extends ProductSearchState {
  final List<Product> products;
  final int totalCount;
  final bool isLoadingMore;

  const ProductSearchLoaded({
    required this.products,
    required this.totalCount,
    this.isLoadingMore = false,
  });

  bool get hasMore => products.length < totalCount;
  bool get isEmpty => products.isEmpty;

  ProductSearchLoaded copyWith({
    List<Product>? products,
    int? totalCount,
    bool? isLoadingMore,
  }) {
    return ProductSearchLoaded(
      products: products ?? this.products,
      totalCount: totalCount ?? this.totalCount,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [products, totalCount, isLoadingMore];
}

class ProductSearchError extends ProductSearchState {
  final String message;

  const ProductSearchError(this.message);

  @override
  List<Object?> get props => [message];
}