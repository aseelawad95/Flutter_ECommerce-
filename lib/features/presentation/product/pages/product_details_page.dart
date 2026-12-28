import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/presentation/cart/bloc/add_to_cart/add_to_cart_cubit.dart';
import 'package:kashop/features/presentation/product/bloc/productDetails/product_details_cubit.dart';
import 'package:kashop/features/presentation/product/widgets/buttom_action.dart';
import 'package:kashop/service_locator.dart';

class ProductDetailsPage extends StatelessWidget {
  final int productId;

  const ProductDetailsPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              sl<ProductDetailsCubit>()..getProductDetails(productId),
        ),
        BlocProvider(create: (_) => sl<AddToCartCubit>()),
      ],
      child: _ProductDetailsView(productId: productId),
    );
  }
}

class _ProductDetailsView extends StatelessWidget {
  const _ProductDetailsView({required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: Icon(
            CupertinoIcons.arrow_left,
            color: AppColors.textColor,
            size: context.r(24),
          ),
        ),
        title: CustomText(
          text: "Product Details",
          color: const Color(0xff121C28),
          fontWeight: FontWeight.bold,
          fontSize: context.sp(18),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: context.w(20)),
            child: Icon(
              CupertinoIcons.heart,
              color: AppColors.textColor,
              size: context.r(24),
            ),
          ),
        ],
      ),
      body: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
        builder: (context, state) {
          if (state is ProductDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ProductDetailsError) {
            return Center(
              child: CustomText(text: state.message, fontSize: context.sp(14)),
            );
          }

          if (state is! ProductDetailsLoaded) return const SizedBox.shrink();

          final product = state.product;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _image(
                  context,
                  product.mainImage,
                  width: double.infinity,
                  height: context.w(390),
                ),
                if (product.subImages.isNotEmpty) ...[
                  SizedBox(height: context.md),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: context.md),
                    child: Row(
                      children: [
                        for (final img in product.subImages)
                          Padding(
                            padding: EdgeInsets.only(right: context.sm),
                            child: _image(
                              context,
                              img,
                              width: context.w(76),
                              height: context.w(76),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
                Padding(
                  padding: EdgeInsets.all(context.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.w(10),
                              vertical: context.h(4),
                            ),
                            color: AppColors.textFieldColor
                                .withValues(alpha: 0.2),
                            child: CustomText(
                              text: "New Arrival",
                              fontSize: context.sp(15),
                            ),
                          ),
                          CustomText(
                            text: "\$${product.price.toStringAsFixed(2)}",
                            fontSize: context.sp(17),
                            color: AppColors.secondaryText,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),
                      SizedBox(height: context.md),
                      CustomText(
                        text: product.name,
                        color: Colors.black,
                        fontSize: context.sp(25),
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(height: context.md),
                      CustomText(
                        text: "Product Description",
                        color: Colors.black,
                        fontSize: context.sp(18),
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: context.xs),
                      CustomText(
                        text: product.description,
                        color: Colors.black,
                        fontSize: context.sp(16),
                      ),
                      SizedBox(height: context.lg),
                      _reviews(context),
                      SizedBox(height: context.xl),
                      BottomActions(productId: productId),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _image(
    BuildContext context,
    String url, {
    required double width,
    required double height,
  }) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => SizedBox(
        width: width,
        height: height,
        child: Icon(Icons.image_not_supported, size: context.r(40)),
      ),
    );
  }

  Widget _reviews(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              text: "Customer Stories",
              fontSize: context.sp(17),
              color: AppColors.secondaryText,
              fontWeight: FontWeight.w500,
            ),
            CustomText(
              text: "View All",
              fontSize: context.sp(17),
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
        SizedBox(height: context.md),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const CircleAvatar(child: Icon(CupertinoIcons.info)),
          title: CustomText(text: "Sarah M.", fontSize: context.sp(15)),
          subtitle: CustomText(
            text: "The precision is incredible for my pour-over coffee. "
                "Looks stunning on my counter too!",
            fontSize: context.sp(13),
          ),
        ),
      ],
    );
  }
}

