import 'package:flutter/cupertino.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/domain/entities/order.dart';
import 'package:kashop/features/presentation/order/widgets/info_row.dart';

class Body extends StatelessWidget {
  const Body({super.key, required this.order});

  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InfoRow(
          icon: CupertinoIcons.location_solid,
          text: "${order.street}, ${order.city}",
        ),
        SizedBox(height: context.sm),
        InfoRow(
          icon: CupertinoIcons.phone_fill,
          text: order.phoneNumber,
        ),
        SizedBox(height: context.sm),
        InfoRow(
          icon: CupertinoIcons.creditcard_fill,
          text: order.paymentMethod.label,
        ),
        SizedBox(height: context.h(10)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              text: "Amount Paid",
              color: AppColors.textColor,
              fontSize: context.sp(12),
            ),
            CustomText(
              text: "\$${order.amountPaid.toStringAsFixed(2)}",
              color: AppColors.primaryColor,
              fontSize: context.sp(16),
              fontWeight: FontWeight.w800,
            ),
          ],
        ),
      ],
    );
  }
}