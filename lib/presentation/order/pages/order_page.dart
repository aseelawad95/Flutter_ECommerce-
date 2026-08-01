import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomText(text: "order")
        ],
      ),
    );
  }
}