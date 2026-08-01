import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomText(text: "cart")
        ],
      ),
    );
  }
}