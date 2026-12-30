import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/domain/entities/order_status.dart';
import 'package:kashop/features/presentation/order/bloc/get_orders_cubit.dart';
import 'package:kashop/features/presentation/order/widgets/order_card.dart';
import 'package:kashop/features/presentation/order/widgets/track_order_sheet.dart';

class OrdersList extends StatelessWidget {
  const OrdersList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetOrdersCubit, GetOrdersState>(
      builder: (context, state) {
        if (state is GetOrdersLoading) {
          return _placeholder(context, const CircularProgressIndicator());
        }

        if (state is GetOrdersError) {
          return _placeholder(
            context,
            CustomText(
              text: state.message,
              color: Colors.red,
              fontSize: context.sp(14),
              textAlign: TextAlign.center,
            ),
          );
        }

        if (state is! GetOrdersLoaded) return const SizedBox.shrink();

        final orders = state.orders;

        if (orders.isEmpty) {
          return _placeholder(
            context,
            CustomText(
              text: "No orders found",
              color: AppColors.textColor,
              fontSize: context.sp(14),
            ),
          );
        }

        return ListView.separated(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: orders.length,
          separatorBuilder: (_, _) => SizedBox(height: context.h(14)),
          itemBuilder: (context, index) {
            final order = orders[index];

            return OrderCard(
              order: order,
              onPrimaryActionTap: () {
                if (order.orderStatus == OrderStatus.shipped) {
                  TrackOrderSheet.show(context, order);
                }
              },
              onSecondaryActionTap: () {},
            );
          },
        );
      },
    );
  }

  Widget _placeholder(BuildContext context, Widget child) {
    return SizedBox(
      height: context.h(200),
      child: Center(child: child),
    );
  }
}