import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/features/presentation/home/widgets/custom_search.dart';
import 'package:kashop/features/presentation/product/bloc/searchProduct/search_product_state.dart';
import 'package:kashop/features/presentation/product/widgets/product_list.dart';


class ProductsSearchPage extends StatefulWidget {
  const ProductsSearchPage({super.key});

  @override
  State<ProductsSearchPage> createState() => _ProductsSearchPageState();
}

class _ProductsSearchPageState extends State<ProductsSearchPage> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // context.read<ProductSearchCubit>().fetch();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 200) {
      context.read<ProductSearchCubit>().loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductSearchCubit>();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: SearchField(
                onSearch: cubit.search,
                initialValue: cubit.filter.search,
              ),
            ),
            Expanded(
              child: BlocBuilder<ProductSearchCubit, ProductSearchState>(
                builder: (context, state) {
                  if (state is ProductSearchError) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(state.message),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: () => cubit.fetch(),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  if (state is ProductSearchLoaded) {
                    if (state.isEmpty) {
                      return const Center(child: Text('No products found'));
                    }
                    return RefreshIndicator(
                      onRefresh: () => cubit.fetch(),
                      child: CustomScrollView(
                        controller: _scrollController,
                        physics: const AlwaysScrollableScrollPhysics(),
                        slivers: [
                          SliverPadding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            sliver: SliverGrid.builder(
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.68,
                              ),
                              itemCount: state.products.length,
                              itemBuilder: (context, index) {
                                final product = state.products[index];
                                return ProductList(
                                  image: product.image,
                                  text: product.name,
                                  price: '\$${product.price}',
                                  isFavorite: product.isFavourite,
                                  onTap: () {
                                    // TODO: add to cart
                                  },
                                  onFavoriteTap: () {
                                    // TODO: toggle favorite
                                  },
                                );
                              },
                            ),
                          ),
                          if (state.isLoadingMore)
                            const SliverToBoxAdapter(
                              child: Padding(
                                padding: EdgeInsets.all(16),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  }

                  // Initial / Loading
                  return const Center(child: CircularProgressIndicator());
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}