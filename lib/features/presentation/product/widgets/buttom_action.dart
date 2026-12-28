import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/message_extension.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/presentation/cart/bloc/add_to_cart/add_to_cart_cubit.dart';

class BottomActions extends StatefulWidget {
  const BottomActions({super.key, required this.productId});

  final int productId;

  @override
  State<BottomActions> createState() => _BottomActionsState();
}

class _BottomActionsState extends State<BottomActions> {
  int _count = 1;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddToCartCubit, AddToCartState>(
      listener: (context, state) {
        if (state is AddToCartError) context.showMessage(state.message);
        if (state is AddToCartLoaded) {
          context.showMessage('Added to cart successfully.');
        }
      },
      child: Row(
        children: [
          _quantity(context),
          SizedBox(width: context.md),
          Expanded(child: _addButton(context)),
        ],
      ),
    );
  }

  Widget _quantity(BuildContext context) {
    return Container(
      width: context.w(126),
      height: context.w(56),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(context.r(40)),
        color: AppColors.textFieldColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          GestureDetector(
            onTap: () {
              if (_count > 1) setState(() => _count--);
            },
            child: Icon(CupertinoIcons.minus, size: context.r(22)),
          ),
          CustomText(
            text: "$_count",
            color: Colors.black,
            fontSize: context.sp(16),
          ),
          GestureDetector(
            onTap: () => setState(() => _count++),
            child: Icon(CupertinoIcons.add, size: context.r(22)),
          ),
        ],
      ),
    );
  }

  Widget _addButton(BuildContext context) {
    return GestureDetector(
      onTap: () => context.read<AddToCartCubit>().addToCart(
            productId: widget.productId,
            count: _count,
          ),
      child: Container(
        height: context.w(56),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(context.r(40)),
          color: AppColors.secondaryText,
        ),
        child: Row(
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