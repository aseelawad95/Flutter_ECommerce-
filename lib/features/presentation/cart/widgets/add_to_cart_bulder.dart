import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/core/helper_function/token_helper.dart';
import 'package:kashop/features/domain/entities/product.dart';
import 'package:kashop/features/presentation/cart/bloc/add_to_cart/add_to_cart_cubit.dart';
import 'package:kashop/features/presentation/favorite/bloc/toggleFavorite/toggle_favorite_cubit.dart';
import 'package:kashop/features/presentation/product/widgets/product_list.dart';

class AddToCartBlocBuilder extends StatefulWidget {
  const AddToCartBlocBuilder({super.key, required this.product});

  final Product product;

  @override
  State<AddToCartBlocBuilder> createState() => _AddToCartBlocBuilderState();
}

class _AddToCartBlocBuilderState extends State<AddToCartBlocBuilder> {
  late bool isFavorite;
  String? userId;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    isFavorite = widget.product.isFavourite;
    _loadUserId();
  }

  Future<void> _loadUserId() async {
    final id = await TokenHelper.getUserId();

    setState(() {
      userId = id;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<AddToCartCubit, AddToCartState>(
          listener: (context, state) {
            if (state is AddToCartError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            } else if (state is AddToCartLoaded) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("تمت الإضافة للسلة بنجاح")),
              );
            }
          },
        ),
        BlocListener<ToggleFavoriteCubit, ToggleFavoriteState>(
          listener: (context, state) {
            if (state is ToggleFavoriteLoaded) {
            setState(() => isFavorite = state.isFavorited);
          }
            if (state is ToggleFavoriteError) {
              setState(() => isFavorite = !isFavorite);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
        ),
      ],
      child: ProductList(
        isFavorite: isFavorite,
        onFavoriteTap: () {
          context.read<ToggleFavoriteCubit>().toggleFavorite(
            widget.product.id,
            userId!,
          );
        },
        onTap: () {
          context.read<AddToCartCubit>().addToCart(
            productId: widget.product.id,
            count: 1,
          );
        },
        image: widget.product.image,
        text: widget.product.name,
        price: "\$${widget.product.price}",
      ),
    );
  }
}
