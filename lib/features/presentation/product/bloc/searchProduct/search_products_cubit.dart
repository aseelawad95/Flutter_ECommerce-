part of 'search_product_state.dart';

class ProductSearchCubit extends Cubit<ProductSearchState> {
  final SearchProductsUseCase searchProductsUseCase;

  ProductSearchCubit(this.searchProductsUseCase)
      : super(const ProductSearchInitial());

  ProductFilter _filter = const ProductFilter();
  ProductFilter get filter => _filter;

  int _requestId = 0;

  Future<void> fetch([ProductFilter? newFilter]) async {
    final id = ++_requestId;
    _filter = (newFilter ?? _filter).copyWith(page: 1);

    emit(const ProductSearchLoading());

    final result = await searchProductsUseCase.call(param: _filter);
    if (isClosed || id != _requestId) return;

    result.fold(
      (failure) => emit(ProductSearchError(failure.message.toString())),
      (page) => emit(
        ProductSearchLoaded(
          products: page.items,
          totalCount: page.totalCount,
        ),
      ),
    );
  }

  Future<void> loadMore() async {
    final current = state;
    if (current is! ProductSearchLoaded ||
        current.isLoadingMore ||
        !current.hasMore) {
      return;
    }

    final id = _requestId;
    final nextFilter = _filter.copyWith(page: _filter.page + 1);

    emit(current.copyWith(isLoadingMore: true));

    final result = await searchProductsUseCase.call(param: nextFilter);
    if (isClosed || id != _requestId) return;

    result.fold(
      (_) => emit(current.copyWith(isLoadingMore: false)),
      (page) {
        _filter = nextFilter;
        emit(
          current.copyWith(
            products: [...current.products, ...page.items],
            totalCount: page.totalCount,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

  void search(String query) {
    if (query == (_filter.search ?? '')) return;
    fetch(_filter.copyWith(search: query, clearSearch: query.isEmpty));
  }

  void setCategory(int? categoryId) => fetch(
        _filter.copyWith(
          categoryId: categoryId,
          clearCategory: categoryId == null,
        ),
      );

  void setPriceRange({double? min, double? max}) => fetch(
        _filter.copyWith(
          minPrice: min,
          maxPrice: max,
          clearMinPrice: min == null,
          clearMaxPrice: max == null,
        ),
      );

  void setMinRate(int? rate) => fetch(
        _filter.copyWith(minRate: rate, clearMinRate: rate == null),
      );

  void clearFilters() => fetch(ProductFilter(limit: _filter.limit));
}