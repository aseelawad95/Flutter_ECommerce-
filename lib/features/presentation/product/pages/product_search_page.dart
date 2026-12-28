import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/presentation/cart/bloc/add_to_cart/add_to_cart_cubit.dart';
import 'package:kashop/features/presentation/cart/widgets/add_to_cart_bulder.dart';
import 'package:kashop/features/presentation/favorite/bloc/toggleFavorite/toggle_favorite_cubit.dart';
import 'package:kashop/features/presentation/home/widgets/custom_search.dart';
import 'package:kashop/features/presentation/product/bloc/searchProduct/search_product_state.dart';
import 'package:kashop/features/presentation/product/pages/product_details_page.dart';
import 'package:kashop/service_locator.dart';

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
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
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
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(context.md),
              child: Row(
                children: [
                  const BackButton(),
                  Expanded(
                    child: SearchField(
                      onSearch: cubit.search,
                      initialValue: cubit.filter.search,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(child: _results(cubit)),
          ],
        ),
      ),
    );
  }

  Widget _results(ProductSearchCubit cubit) {
    return BlocBuilder<ProductSearchCubit, ProductSearchState>(
      builder: (context, state) {
        if (state is ProductSearchError) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomText(text: state.message, fontSize: context.sp(14)),
                SizedBox(height: context.sm),
                ElevatedButton(
                  onPressed: () => cubit.fetch(),
                  child: CustomText(text: 'Retry', fontSize: context.sp(14)),
                ),
              ],
            ),
          );
        }

        if (state is! ProductSearchLoaded) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.isEmpty) {
          return Center(
            child: CustomText(
              text: 'No products found',
              fontSize: context.sp(14),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => cubit.fetch(),
          child: CustomScrollView(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: context.sm),
                sliver: SliverGrid.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.73,
                  ),
                  itemCount: state.products.length,
                  itemBuilder: (context, index) {
                    final product = state.products[index];

                    return GestureDetector(
                      key: ValueKey(product.id),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ProductDetailsPage(productId: product.id),
                        ),
                      ),
                      child: MultiBlocProvider(
                        providers: [
                          BlocProvider(create: (_) => sl<AddToCartCubit>()),
                          BlocProvider(
                            create: (_) => sl<ToggleFavoriteCubit>(),
                          ),
                        ],
                        child: AddToCartBlocBuilder(product: product),
                      ),
                    );
                  },
                ),
              ),
              if (state.isLoadingMore)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(context.md),
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}