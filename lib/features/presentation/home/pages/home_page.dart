import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/presentation/cart/bloc/add_to_cart/add_to_cart_cubit.dart';
import 'package:kashop/features/presentation/cart/widgets/add_to_cart_bulder.dart';
import 'package:kashop/features/presentation/category/bloc/category_cubit.dart';
import 'package:kashop/features/presentation/category/widgets/category_list.dart';
import 'package:kashop/features/presentation/favorite/bloc/toggleFavorite/toggle_favorite_cubit.dart';
import 'package:kashop/features/presentation/home/widgets/banner.dart';
import 'package:kashop/features/presentation/home/widgets/custom_search.dart';
import 'package:kashop/features/presentation/home/widgets/home_app_bar.dart';
import 'package:kashop/features/presentation/product/bloc/product/products_cubit.dart';
import 'package:kashop/features/presentation/product/bloc/searchProduct/search_product_state.dart';
import 'package:kashop/features/presentation/product/pages/product_details_page.dart';
import 'package:kashop/features/presentation/product/pages/product_search_page.dart';
import 'package:kashop/service_locator.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<CategoryCubit>()),
        BlocProvider(create: (_) => sl<ProductsCubit>()..getAllProducts()),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: const HomeAppBar(),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.md),
          child: CustomScrollView(
            slivers: [
              _searchBar(context),
              SliverToBoxAdapter(child: _header(context)),
              _productsGrid(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _searchBar(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      automaticallyImplyLeading: false,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleSpacing: 0,
      toolbarHeight: context.h(80),
      backgroundColor: Colors.white,
      title: SearchField(
        onSearch: (query) => _openSearch(context, query),
      ),
    );
  }

  void _openSearch(BuildContext context, String query) {
    if (query.isEmpty) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => sl<ProductSearchCubit>()..search(query),
          child: const ProductsSearchPage(),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BannerWidget(),
        const CategoryList(),
        SizedBox(height: context.lg),
        CustomText(
          text: "Featured Products",
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: context.sp(17),
        ),
        SizedBox(height: context.sm),
      ],
    );
  }

   Widget _productsGrid() {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        if (state is ProductsError) {
          return _gridMessage(
            context,
            Column(
              children: [
                CustomText(
                  text: state.message,
                  color: Colors.red,
                  fontSize: context.sp(14),
                  textAlign: TextAlign.center,
                ),
                TextButton(
                  onPressed: () =>
                      context.read<ProductsCubit>().getAllProducts(),
                  child: CustomText(text: 'Retry', fontSize: context.sp(14)),
                ),
              ],
            ),
          );
        }

        if (state is! ProductsLoaded) {
          return _gridMessage(context, const CircularProgressIndicator());
        }

        final products = state.products;

        if (products.isEmpty) {
          return _gridMessage(
            context,
            CustomText(text: 'No products found', fontSize: context.sp(14)),
          );
        }

        return SliverGrid(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.73,
            mainAxisSpacing: context.w(2),
          ),
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final product = products[index];

              return GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailsPage(productId: product.id),
                  ),
                ),
                child: MultiBlocProvider(
                  providers: [
                    BlocProvider(create: (_) => sl<AddToCartCubit>()),
                    BlocProvider(create: (_) => sl<ToggleFavoriteCubit>()),
                  ],
                  child: AddToCartBlocBuilder(product: product),
                ),
              );
            },
            childCount: products.length,
          ),
        );
      },
    );
  }

  Widget _gridMessage(BuildContext context, Widget child) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(context.lg),
        child: Center(child: child),
      ),
    );
  }
}