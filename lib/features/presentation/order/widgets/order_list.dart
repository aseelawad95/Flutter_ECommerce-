// lib/presentation/order/widgets/orders_list.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/features/presentation/order/bloc/get_orders_cubit.dart';
import 'package:kashop/features/presentation/order/widgets/order_card.dart';

class OrdersList extends StatefulWidget {
  const OrdersList({super.key});

  @override
  State<OrdersList> createState() => _OrdersListState();
}

class _OrdersListState extends State<OrdersList> {


  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: size.height * 0.02),
        CustomText(
          text: "Orders",
          fontWeight: FontWeight.bold,
          fontSize: 17,
        ),
        SizedBox(height: size.height * 0.02),

        BlocBuilder<GetOrdersCubit, GetOrdersState>(
          builder: (context, state) {
            if (state is GetOrdersLoading) {
              return const SizedBox(
                height: 200,
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (state is GetOrdersError) {
              return SizedBox(
                height: 200,
                child: Center(
                  child: CustomText(
                    text: state.message,
                    color: Colors.red,
                  ),
                ),
              );
            }

            if (state is GetOrdersLoaded) {
              final orders = state.orders;

              if (orders.isEmpty) {
                return SizedBox(
                  height: 200,
                  child: Center(
                    child: CustomText(
                      text: "No orders found",
                      color: AppColors.textColor,
                    ),
                  ),
                );
              }

              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: orders.length,
                separatorBuilder: (_, __) => SizedBox(height: size.height * 0.015),
                itemBuilder: (context, index) {
                  final order = orders[index];
                  return OrderCard(
                    order: order,
                    onPrimaryActionTap: () {},
                    onSecondaryActionTap: () {},
                  );
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}