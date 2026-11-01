import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/features/presentation/cart/bloc/add_to_cart/add_to_cart_cubit.dart';
import 'package:kashop/features/presentation/cart/widgets/add_to_cart_bulder.dart';
import 'package:kashop/features/presentation/category/bloc/category_cubit.dart';
import 'package:kashop/features/presentation/favorite/bloc/toggleFavorite/toggle_favorite_cubit.dart';
import 'package:kashop/features/presentation/home/widgets/banner.dart';
import 'package:kashop/features/presentation/category/widgets/category_list.dart';
import 'package:kashop/features/presentation/home/widgets/custom_search.dart';
import 'package:kashop/features/presentation/home/widgets/home_app_bar.dart';
import 'package:kashop/features/presentation/product/bloc/product/products_cubit.dart';
import 'package:kashop/features/presentation/product/bloc/searchProduct/search_product_state.dart';
import 'package:kashop/features/presentation/product/pages/product_details_page.dart';
import 'package:kashop/features/presentation/product/pages/product_search_page.dart';
import 'package:kashop/service_locator.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
     appBar: const HomeAppBar(),
      body: Padding(
        padding: const EdgeInsets.only(top: 15, left: 16, right: 16),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
                    pinned: true,
                    elevation: 0,
                    collapsedHeight: 100,
                    backgroundColor: Colors.white,
                    flexibleSpace: SearchField(
                      onSearch: (query) {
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
                      },
                    ),
                  ),

            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BannerWidget(),
                  BlocProvider(
                    create: (_) => sl<CategoryCubit>(),
                    child: CategoryList(),
                  ),
                  SizedBox(height: size.height * 0.03),
                  CustomText(
                    text: "Featured Products",
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                  SizedBox(height: size.height * 0.01),
                ],
              ),
            ),

            BlocProvider(
              create: (_) => sl<ProductsCubit>()..getAllProducts(),
              child: BlocBuilder<ProductsCubit, ProductsState>(
                builder: (context, state) {
                  if (state is ProductsLoaded) {
                    final products = state.products;
                    debugPrint("products : $products");
                    return SliverGrid(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final product = products[index];
                        debugPrint("product : $product");
                        return GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ProductDetailsPage(productId: product.id),
                              ),
                            );
                          },
                          child: BlocProvider(
                            create: (_) => sl<AddToCartCubit>(),
                            child: BlocProvider(
                              create: (_) => sl<ToggleFavoriteCubit>(),
                              child: AddToCartBlocBuilder(product: product),
                            ),
                          ),
                        );
                      }, childCount: products.length),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.73,
                        mainAxisSpacing: 2,
                      ),
                    );
                  }

                  return const SliverToBoxAdapter(child: SizedBox());
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

