// lib/features/orders/presentation/widgets/order_card.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/features/domain/entities/order.dart';
import 'order_status_badge.dart';
import 'order_action_buttons.dart';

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
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.textFieldColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Header(order: order),
          const SizedBox(height: 12),
          Divider(height: 1, color: AppColors.textFieldColor),
          const SizedBox(height: 12),
          _Body(order: order),
          const SizedBox(height: 14),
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

class _Header extends StatelessWidget {
  const _Header({required this.order});

  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('MMM d, yyyy').format(order.orderDate);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: "#ORD-${order.id.toString().padLeft(5, '0')}",
              color: AppColors.primaryColor,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
            const SizedBox(height: 2),
            CustomText(
              text: formattedDate,
              color: AppColors.textColor,
              fontSize: 11,
            ),
          ],
        ),
        OrderStatusBadge(status: order.orderStatus),
      ],
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.order});

  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _InfoRow(
          icon: CupertinoIcons.location_solid,
          text: "${order.street}, ${order.city}",
        ),
        const SizedBox(height: 8),
        _InfoRow(
          icon: CupertinoIcons.phone_fill,
          text: order.phoneNumber,
        ),
        const SizedBox(height: 8),
        _InfoRow(
          icon: CupertinoIcons.creditcard_fill,
          text: order.paymentMethod.label,
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              text: "Amount Paid",
              color: AppColors.textColor,
              fontSize: 12,
            ),
            CustomText(
              text: "\$${order.amountPaid.toStringAsFixed(2)}",
              color: AppColors.primaryColor,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ],
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppColors.textColor),
        const SizedBox(width: 6),
        Expanded(
          child: CustomText(
            text: text,
            color: AppColors.textColor,
            fontSize: 13,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}