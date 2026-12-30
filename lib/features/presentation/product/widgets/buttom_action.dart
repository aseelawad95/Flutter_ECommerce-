import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/message_extension.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/presentation/cart/bloc/add_to_cart/add_to_cart_cubit.dart';

class BottomActions extends StatelessWidget {
  const BottomActions({super.key, required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddToCartCubit, AddToCartState>(
      listener: (context, state) {
        if (state is AddToCartError) _show(context, state.message);
        if (state is AddToCartLoaded) {
          _show(context, 'Added to cart successfully.');
        }
      },
      builder: (context, state) {
        final isLoading = state is AddToCartLoading;

        return Row(
          children: [
            SizedBox(width: context.md),
            Expanded(child: _addButton(context, isLoading)),
          ],
        );
      },
    );
  }

  void _show(BuildContext context, String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    context.showMessage(message);
  }

  Widget _addButton(BuildContext context, bool isLoading) {
    return GestureDetector(
      onTap: isLoading
          ? null
          : () => context.read<AddToCartCubit>().addToCart(
                productId: productId,
                count: 1,
              ),
      child: Container(
        height: context.w(56),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(context.r(40)),
          color: AppColors.secondaryText,
        ),
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(color: Colors.white),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    CupertinoIcons.shopping_cart,
                    color: Colors.white,
                    size: context.r(24),
                  ),
                  SizedBox(width: context.sm),
                  CustomText(
                    text: "Add to Cart",
                    color: Colors.white,
                    fontSize: context.sp(20),
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
      ),
    );
  }
}