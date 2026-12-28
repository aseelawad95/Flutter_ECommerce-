import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/domain/entities/order.dart';
import 'package:kashop/features/presentation/order/widgets/order_status_badge.dart';

class Header extends StatelessWidget {
  const Header({super.key, required this.order});

  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('MMM d, yyyy').format(order.orderDate);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: "#ORD-${order.id.toString().padLeft(5, '0')}",
                color: AppColors.primaryColor,
                fontSize: context.sp(13),
                fontWeight: FontWeight.w700,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: context.h(2)),
              CustomText(
                text: formattedDate,
                color: AppColors.textColor,
                fontSize: context.sp(11),
              ),
            ],
          ),
        ),
        SizedBox(width: context.sm),
        OrderStatusBadge(status: order.orderStatus),
      ],
    );
  }
}
