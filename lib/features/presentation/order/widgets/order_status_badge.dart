import 'package:flutter/cupertino.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/domain/entities/order_status.dart';

class OrderStatusBadge extends StatelessWidget {
  const OrderStatusBadge({super.key, required this.status});

  final OrderStatus status;

  _StatusStyle get _style => switch (status) {
        OrderStatus.delivered => _StatusStyle(
            label: "Delivered",
            bg: AppColors.secondaryColor.withValues(alpha: 0.15),
            color: AppColors.primaryColor,
            icon: CupertinoIcons.checkmark_circle_fill,
          ),
        OrderStatus.shipped => _StatusStyle(
            label: "Shipped",
            bg: AppColors.thirdColor,
            color: AppColors.primaryColor,
            icon: CupertinoIcons.paperplane_fill,
          ),
        OrderStatus.pending => _StatusStyle(
            label: "Pending",
            bg: AppColors.fourthColor.withValues(alpha: 0.15),
            color: AppColors.secondaryText,
            icon: CupertinoIcons.clock_fill,
          ),
        OrderStatus.cancelled => _StatusStyle(
            label: "Cancelled",
            bg: AppColors.textColor.withValues(alpha: 0.12),
            color: AppColors.textColor,
            icon: CupertinoIcons.xmark_circle_fill,
          ),
      };

  @override
  Widget build(BuildContext context) {
    final style = _style;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.w(10),
        vertical: context.h(6),
      ),
      decoration: BoxDecoration(
        color: style.bg,
        borderRadius: BorderRadius.circular(context.r(20)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(style.icon, size: context.r(12), color: style.color),
          SizedBox(width: context.xs),
          CustomText(
            text: style.label,
            color: style.color,
            fontSize: context.sp(12),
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