// lib/features/orders/presentation/widgets/order_status_badge.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/features/domain/entities/order_status.dart';


class OrderStatusBadge extends StatelessWidget {
  const OrderStatusBadge({super.key, required this.status});

  final OrderStatus status;

  _StatusStyle get _style {
    switch (status) {
      case OrderStatus.delivered:
        return _StatusStyle(
          label: "Delivered",
          bg: AppColors.secondaryColor.withOpacity(0.15),
          color: AppColors.primaryColor,
          icon: CupertinoIcons.checkmark_circle_fill,
        );
      case OrderStatus.shipped:
        return _StatusStyle(
          label: "Shipped",
          bg: AppColors.thirdColor,
          color: AppColors.primaryColor,
          icon: CupertinoIcons.paperplane_fill,
        );
      case OrderStatus.pending:
        return _StatusStyle(
          label: "Pending",
          bg: AppColors.fourthColor.withOpacity(0.15),
          color: AppColors.secondaryText,
          icon: CupertinoIcons.clock_fill,
        );
      case OrderStatus.cancelled:
        return _StatusStyle(
          label: "Cancelled",
          bg: AppColors.textColor.withOpacity(0.12),
          color: AppColors.textColor,
          icon: CupertinoIcons.xmark_circle_fill,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = _style;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: style.bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(style.icon, size: 12, color: style.color),
          const SizedBox(width: 4),
          CustomText(
            text: style.label,
            color: style.color,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}

class _StatusStyle {
  const _StatusStyle({
    required this.label,
    required this.bg,
    required this.color,
    required this.icon,
  });

  final String label;
  final Color bg;
  final Color color;
  final IconData icon;
}