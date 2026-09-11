import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_btn.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/features/presentation/cart/bloc/getcart/getcart_cubit.dart';

class CartItemList extends StatefulWidget {
  const CartItemList({super.key});

  @override
  State<CartItemList> createState() => _CartItemListState();
}

class _CartItemListState extends State<CartItemList> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocBuilder<GetcartCubit, GetcartState>(
      builder: (context, state) {
        if (state is CartsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is CartsError) {
          print(state.message);
          return Text(state.message);
        }

        if (state is CartsLoaded) {
          final cartItems = state.carts;

          double subTotal =
              cartItems.fold(0.0, (sum, item) => sum + item.subTotal);
          double total = subTotal;

          return StatefulBuilder(
            builder: (context, setState) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomText(
                    text: "Your Cart",
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: "${cartItems.length} items selected",
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 15,
                      ),
                      const CustomText(
                        text: "Clear All",
                        color: Colors.red,
                        fontWeight: FontWeight.w400,
                        fontSize: 15,
                      ),
                    ],
                  ),
                  SizedBox(height: size.height * 0.03),

                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: cartItems.length,
                    separatorBuilder: (_, _) =>
                        SizedBox(height: size.height * 0.02),
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      return Card(
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: CachedNetworkImage(
                                imageUrl: item.productImage,
                                fit: BoxFit.fill,
                                width: 100,
                                height: 120,
                                placeholder: (context, url) => Container(
                                  width: 100,
                                  height: 120,
                                  color: Colors.grey[200],
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  ),
                                ),
                                errorWidget: (context, url, error) =>
                                    Image.asset(
                                  "assets/home/heter.jpg",
                                  width: 100,
                                  height: 120,
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: CustomText(
                                            text: item.productName,
                                          ),
                                        ),
                                        const Icon(CupertinoIcons.trash),
                                      ],
                                    ),
                                    if (item.discount > 0)
                                      CustomText(
                                        text: "Discount: ${item.discount}%",
                                        color: Colors.red,
                                      ),
                                    SizedBox(height: size.height * 0.03),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CustomText(
                                          text:
                                              "\$${item.subTotal.toStringAsFixed(2)}",
                                          color: AppColors.primaryColor,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        Container(
                                          width: 118,
                                          height: 40,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(50),
                                            color: AppColors.secondaryColor
                                                .withOpacity(0.2),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceAround,
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  setState(() {
                                                    item.count++;
                                                    item.subTotal =
                                                        item.price * item.count;
                                                    subTotal = cartItems.fold(
                                                        0.0,
                                                        (sum, i) =>
                                                            sum + i.subTotal);
                                                    total = subTotal;
                                                  });
                                                },
                                                child: const Icon(
                                                    CupertinoIcons.add),
                                              ),
                                              CustomText(
                                                text: "${item.count}",
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              GestureDetector(
                                                onTap: () {
                                                  setState(() {
                                                    if (item.count > 1) {
                                                      item.count--;
                                                      item.subTotal =
                                                          item.price *
                                                              item.count;
                                                      subTotal = cartItems.fold(
                                                          0.0,
                                                          (sum, i) =>
                                                              sum + i.subTotal);
                                                      total = subTotal;
                                                    }
                                                  });
                                                },
                                                child: const Icon(
                                                    CupertinoIcons.minus),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  ),

                  SizedBox(height: size.height * 0.06),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: "Subtotal",
                        color: AppColors.textColor,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text: "\$${subTotal.toStringAsFixed(2)}",
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  SizedBox(height: size.height * 0.04),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: "Shipping",
                        color: AppColors.textColor,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text: "Calculated at next step",
                        color: AppColors.secondaryText,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  SizedBox(height: size.height * 0.01),
                  const Divider(),
                  SizedBox(height: size.height * 0.01),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CustomText(
                        text: "Total",
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                      CustomText(
                        text: "\$${total.toStringAsFixed(2)}",
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  SizedBox(height: size.height * 0.04),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: "Promo code",
                        color: AppColors.textColor,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text: "Apply",
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                  SizedBox(height: size.height * 0.04),
                  CustomBtn(
                    fontSize: 20,
                    borderRadius: 30,
                    width: 350,
                    text: "Checkout",
                    color: AppColors.fourthColor,
                    icon: CupertinoIcons.arrow_right,
                  ),
                ],
              );
            },
          );
        }

        return const SizedBox();
      },
    );
  }
}
