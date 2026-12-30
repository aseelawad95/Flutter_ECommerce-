import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_btn.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/message_extension.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/data/source/payment_luncher_service.dart';
import 'package:kashop/features/domain/entities/payment_method.dart';
import 'package:kashop/features/presentation/cart/bloc/getcart/getcart_cubit.dart';
import 'package:kashop/features/presentation/checkout/bloc/checkout/checkout_cubit.dart';
import 'package:kashop/features/presentation/checkout/widgets/payment_method.dart';
import 'package:kashop/service_locator.dart';

class CartItemList extends StatefulWidget {
  const CartItemList({super.key});

  @override
  State<CartItemList> createState() => _CartItemListState();
}

class _CartItemListState extends State<CartItemList> {
  PaymentMethod _selectedPayment = PaymentMethod.cash;

  final _streetController = TextEditingController();
  final _cityController = TextEditingController();

  @override
  void dispose() {
    _streetController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  void _onCheckout() {
    final street = _streetController.text.trim();
    final city = _cityController.text.trim();

    if (street.isEmpty || city.isEmpty) {
      context.showMessage('Please enter your street and city.');
      return;
    }

    context.read<CheckoutCubit>().checkout(
          street: street,
          city: city,
          paymentMethod: _selectedPayment,
        );
  }

  Future<void> _removeItem(int productId) async {
    final error = await context.read<GetcartCubit>().removeItem(productId);

    if (error != null && mounted) context.showMessage(error);
  }

  Future<void> _updateQuantity(int productId, int count) async {
    final error =
        await context.read<GetcartCubit>().updateQuantity(productId, count);

    if (error != null && mounted) context.showMessage(error);
  }

  Future<void> _handleCheckoutSuccess(CheckoutSuccess state) async {
    final checkoutCubit = context.read<CheckoutCubit>();

    if (state.paymentMethod == PaymentMethod.cash) {
      context.showMessage('Order confirmed. Pay on delivery.');
      checkoutCubit.resetIdempotencyKey();
      context.read<GetcartCubit>().getCarts();
      return;
    }

    final stripeUrl = state.checkout.stripeUrl;
    if (stripeUrl == null || stripeUrl.isEmpty) {
      context.showMessage('No payment link received from the server.');
      return;
    }

    final result = await sl<PaymentLauncherService>().openCheckout(stripeUrl);

    result.fold(
      (failure) {
        if (mounted) context.showMessage(failure.message);
      },
      (_) => checkoutCubit.resetIdempotencyKey(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetcartCubit, GetcartState>(
      builder: (context, state) {
        if (state is CartsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is CartsError) {
          return Center(
            child: CustomText(text: state.message, fontSize: context.sp(14)),
          );
        }

        if (state is! CartsLoaded) return const SizedBox.shrink();

        final cartItems = state.carts;

        if (cartItems.isEmpty) {
          return SizedBox(
            width: double.infinity,
            height: MediaQuery.sizeOf(context).height * 0.7,
            child: Center(
              child: CustomText(
                text: "Your cart is empty",
                fontSize: context.sp(16),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        final double subTotal =
            cartItems.fold(0.0, (sum, item) => sum + item.subTotal);

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: "Your Cart",
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: context.sp(20),
              ),
              _row(
                context,
                label: "${cartItems.length} items selected",
                value: "Clear All",
                valueColor: Colors.red,
              ),
              SizedBox(height: context.lg),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: cartItems.length,
                separatorBuilder: (_, _) => SizedBox(height: context.md),
                itemBuilder: (context, index) {
                  final item = cartItems[index];

                  return Card(
                    color: Colors.white,
                    child: Row(
                      children: [
                        _productImage(context, item.productImage),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.all(context.sm),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: CustomText(
                                        text: item.productName,
                                        fontSize: context.sp(14),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () =>
                                          _removeItem(item.productId),
                                      icon: Icon(CupertinoIcons.trash,
                                          size: context.r(22)),
                                    ),
                                  ],
                                ),
                                if (item.discount > 0)
                                  CustomText(
                                    text: "Discount: ${item.discount}%",
                                    color: Colors.red,
                                    fontSize: context.sp(13),
                                  ),
                                SizedBox(height: context.lg),
                                Row(
                                  children: [
                                    Expanded(
                                      child: CustomText(
                                        text:
                                            "\$${item.subTotal.toStringAsFixed(2)}",
                                        color: AppColors.primaryColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: context.sp(14),
                                      ),
                                    ),
                                    _quantityControl(
                                      context,
                                      count: item.count,
                                      onAdd: () => _updateQuantity(
                                        item.productId,
                                        item.count + 1,
                                      ),
                                      onRemove: () {
                                        if (item.count > 1) {
                                          _updateQuantity(
                                            item.productId,
                                            item.count - 1,
                                          );
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: context.xl),
              _row(
                context,
                label: "Subtotal",
                value: "\$${subTotal.toStringAsFixed(2)}",
              ),
              SizedBox(height: context.lg),
              _row(
                context,
                label: "Shipping",
                value: "Calculated at next step",
                valueColor: AppColors.secondaryText,
              ),
              SizedBox(height: context.sm),
              const Divider(),
              SizedBox(height: context.sm),
              _row(
                context,
                label: "Total",
                value: "\$${subTotal.toStringAsFixed(2)}",
                valueColor: AppColors.primaryColor,
                fontSize: context.sp(20),
              ),
              SizedBox(height: context.lg),
              _row(
                context,
                label: "Promo code",
                value: "Apply",
                valueColor: AppColors.primaryColor,
              ),
              SizedBox(height: context.lg),
              _addressField(context, _streetController, 'Street'),
              SizedBox(height: context.md),
              _addressField(context, _cityController, 'City'),
              SizedBox(height: context.lg),
              PaymentMethodSelector(
                selected: _selectedPayment,
                onChanged: (method) {
                  setState(() => _selectedPayment = method);
                },
              ),
              SizedBox(height: context.xl),
              _checkoutButton(),
            ],
          ),
        );
      },
    );
  }

  Widget _productImage(BuildContext context, String url) {
    final width = context.w(100);
    final height = context.w(120);

    return ClipRRect(
      borderRadius: BorderRadius.circular(context.r(10)),
      child: CachedNetworkImage(
        imageUrl: url,
        width: width,
        height: height,
        fit: BoxFit.cover,
        placeholder: (_, _) => Container(
          width: width,
          height: height,
          color: Colors.grey[200],
          child: const Center(
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
        errorWidget: (_, _, _) => Image.asset(
          "assets/home/heter.jpg",
          width: width,
          height: height,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _quantityControl(
    BuildContext context, {
    required int count,
    required VoidCallback onAdd,
    required VoidCallback onRemove,
  }) {
    return Container(
      width: context.w(110),
      height: context.w(40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(context.r(50)),
        color: AppColors.secondaryColor.withValues(alpha: 0.2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          GestureDetector(
            onTap: onAdd,
            child: Icon(CupertinoIcons.add, size: context.r(22)),
          ),
          CustomText(
            text: "$count",
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: context.sp(14),
          ),
          GestureDetector(
            onTap: onRemove,
            child: Icon(CupertinoIcons.minus, size: context.r(22)),
          ),
        ],
      ),
    );
  }

  Widget _row(
    BuildContext context, {
    required String label,
    required String value,
    Color? valueColor,
    double? fontSize,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          text: label,
          color: AppColors.textColor,
          fontWeight: FontWeight.bold,
          fontSize: fontSize ?? context.sp(14),
        ),
        CustomText(
          text: value,
          color: valueColor ?? Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: fontSize ?? context.sp(14),
        ),
      ],
    );
  }

  Widget _addressField(
    BuildContext context,
    TextEditingController controller,
    String label,
  ) {
    return TextField(
      controller: controller,
      style: TextStyle(fontSize: context.sp(14)),
      decoration: InputDecoration(labelText: label),
    );
  }

  Widget _checkoutButton() {
    return BlocConsumer<CheckoutCubit, CheckoutState>(
      listener: (context, state) {
        if (state is CheckoutError) context.showMessage(state.message);
        if (state is CheckoutSuccess) _handleCheckoutSuccess(state);
      },
      builder: (context, state) {
        if (state is CheckoutLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return Center(
          child: GestureDetector(
            onTap: _onCheckout,
            child: CustomBtn(
              fontSize: context.sp(20),
              borderRadius: context.buttonRadius,
              width: context.w(350),
              text: "Checkout",
              color: AppColors.fourthColor,
              icon: CupertinoIcons.arrow_right,
            ),
          ),
        );
      },
    );
  }
}