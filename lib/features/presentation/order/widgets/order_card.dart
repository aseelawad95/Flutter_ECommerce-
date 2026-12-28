import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/domain/entities/order.dart';
import 'package:kashop/features/presentation/order/widgets/body.dart';
import 'package:kashop/features/presentation/order/widgets/header.dart';

import 'order_action_buttons.dart';
import 'order_status_badge.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.order,
    this.onPrimaryActionTap,
    this.onSecondaryActionTap,
  });

  final OrderEntity order;
  final VoidCallback? onPrimaryActionTap;
  final VoidCallback? onSecondaryActionTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(context.w(14)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(context.fieldRadius),
        border: Border.all(color: AppColors.textFieldColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Header(order: order),
          SizedBox(height: context.h(12)),
          Divider(height: 1, color: AppColors.textFieldColor),
          SizedBox(height: context.h(12)),
          Body(order: order),
          SizedBox(height: context.h(14)),
          OrderActionButtons(
            status: order.orderStatus,
            onPrimaryTap: onPrimaryActionTap,
            onSecondaryTap: onSecondaryActionTap,
          ),
        ],
      ),
    );
  }
}




