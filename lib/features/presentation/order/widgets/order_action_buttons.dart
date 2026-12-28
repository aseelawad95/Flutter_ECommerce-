import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/domain/entities/order_status.dart';
import 'package:kashop/features/presentation/order/widgets/order_button.dart';

class OrderActionButtons extends StatelessWidget {
  const OrderActionButtons({
    super.key,
    required this.status,
    this.onPrimaryTap,
    this.onSecondaryTap,
  });

  final OrderStatus status;
  final VoidCallback? onPrimaryTap;
  final VoidCallback? onSecondaryTap;

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case OrderStatus.delivered:
        return Row(
          children: [
            Expanded(
              child: OrderButton(
                label: "Order Details",
                onTap: onSecondaryTap,
              ),
            ),
            SizedBox(width: context.w(10)),
            Expanded(
              child: OrderButton(
                label: "Reorder",
                onTap: onPrimaryTap,
                backgroundColor: AppColors.primaryColor,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        );

      case OrderStatus.shipped:
        return SizedBox(
          width: double.infinity,
          child: OrderButton(
            label: "Track Order",
            icon: CupertinoIcons.location_solid,
            onTap: onPrimaryTap,
            backgroundColor: AppColors.thirdColor,
          ),
        );

      case OrderStatus.pending:
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              text: "Cancel Order",
              color: AppColors.secondaryText,
              fontWeight: FontWeight.w600,
              fontSize: context.sp(13),
              onTap: onSecondaryTap,
            ),
            OrderButton(label: "Contact Support", onTap: onPrimaryTap),
          ],
        );

      case OrderStatus.cancelled:
        return OrderButton(label: "Order Details", onTap: onSecondaryTap);
    }
  }
}

