import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/features/presentation/home/pages/root.dart';
import 'package:kashop/features/presentation/product/bloc/productDetails/product_details_cubit.dart';
import 'package:kashop/service_locator.dart';

class ProductDetailsPage extends StatelessWidget {
  final int productId;

  const ProductDetailsPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ProductDetailsCubit>()..getProductDetails(productId),
      child: const _ProductDetailsView(),
    );
  }
}

class _ProductDetailsView extends StatelessWidget {
  const _ProductDetailsView();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
            backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => Root()));
          },
          child: Icon(CupertinoIcons.arrow_left, color: AppColors.textColor)),
        title: CustomText(
          text: "Product Details",
          color: Color(0xff121C28),
          fontWeight: FontWeight.bold,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Icon(CupertinoIcons.heart, color: AppColors.textColor),
          ),
        ],
      ),
      body: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
        builder: (context, state) {
          if (state is ProductDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ProductDetailsError) {
            return Center(child: CustomText(text: state.message));
          }

          if (state is ProductDetailsLoaded) {
            final product = state.product;

            return SingleChildScrollView(
              child: Column(
                children: [
                  Image.network(
                    product.mainImage,
                    width: 390,
                    height: 390,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.image_not_supported, size: 100),
                  ),
                  SizedBox(height: size.height * 0.02),
                  if (product.subImages.isNotEmpty)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: product.subImages.map((img) {
                        return Image.network(
                          img,
                          width: 76,
                          height: 76,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.image_not_supported),
                        );
                      }).toList(),
                    ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.textFieldColor.withOpacity(0.2),
                              ),
                              child: const CustomText(
                                text: "New Arrival",
                                fontSize: 15,
                              ),
                            ),
                            CustomText(
                              text: "\$${product.price.toStringAsFixed(2)}",
                              fontSize: 17,
                              color: AppColors.secondaryText,
                              fontWeight: FontWeight.bold,
                            ),
                          ],
                        ),
                        SizedBox(height: size.height * 0.02),
                        CustomText(
                          text: product.name,
                          color: Colors.black,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(height: size.height * 0.02),
                        const CustomText(
                          text: "Product Description",
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                        CustomText(
                          text: product.description,
                          color: Colors.black,
                          fontSize: 16,
                        ),
                        SizedBox(height: size.height * 0.03),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                              text: "Customer Stories",
                              fontSize: 17,
                              color: AppColors.secondaryText,
                              fontWeight: FontWeight.w500,
                            ),
                            CustomText(
                              text: "View All",
                              fontSize: 17,
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                         SizedBox(height: size.height * 0.03),
                        ListTile(
                          leading: CircleAvatar(
                              child: Icon(CupertinoIcons.info),
                          ),
                          title: CustomText(text: "Sarah M."),
                          subtitle: CustomText(text: "fgbhnjmuki"),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 19),
                          child: CustomText(text: "The precision is incredible for my pour-over \ncoffee. Looks stunning on my counter too!"),
                        ),
                        SizedBox(height: size.height * 0.09),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Container(
                              width: 126,
                              height: 56,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                              color: AppColors.textFieldColor
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Icon(CupertinoIcons.minus),
                                  CustomText(text: "1",color: Colors.black,),
                                  Icon(CupertinoIcons.add)
                                ],
                              ),
                            ),
                            Container(
                              width: 208,
                              height: 56,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                color: AppColors.secondaryText
                              ),
                              child:Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Icon(CupertinoIcons.shopping_cart, color: Colors.white,),
                                  CustomText(text: "Add to Cart",
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  )
                                ],
                              ) ,
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}