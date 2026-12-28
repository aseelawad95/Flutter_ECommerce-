import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/presentation/cart/bloc/getcart/getcart_cubit.dart';
import 'package:kashop/features/presentation/cart/widgets/cart_item_list.dart';
import 'package:kashop/features/presentation/checkout/bloc/checkout/checkout_cubit.dart';
import 'package:kashop/service_locator.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<GetcartCubit>()..getCarts()),
        BlocProvider(create: (_) => CheckoutCubit()),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(context.md),
            child: const CartItemList(),
          ),
        ),
      ),
    );
  }
}