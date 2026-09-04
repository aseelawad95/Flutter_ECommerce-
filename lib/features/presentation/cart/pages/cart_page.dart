import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/features/presentation/cart/pages/bloc/getcart/getcart_cubit.dart';
import 'package:kashop/features/presentation/cart/widgets/cart_item_list.dart';
import 'package:kashop/service_locator.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Icon(CupertinoIcons.arrow_left, color: AppColors.primaryColor),
        title: CustomText(
          text: "ShopEase",
          color: AppColors.primaryColor,
          fontWeight: FontWeight.bold,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Icon(CupertinoIcons.bell, color: AppColors.textColor),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BlocProvider(
                  create: (_) => sl<GetcartCubit>()..getCarts(),
                  child: CartItemList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
