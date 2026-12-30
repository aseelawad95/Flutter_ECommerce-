import 'package:flutter/material.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/features/domain/entities/order.dart';
import 'package:kashop/features/domain/entities/order_status.dart';

class TrackOrderSheet extends StatelessWidget {
  const TrackOrderSheet({super.key, required this.order});

  final OrderEntity order;

  static Future<void> show(BuildContext context, OrderEntity order) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => TrackOrderSheet(order: order),
    );
  }

  @override
  Widget build(BuildContext context) {
    const steps = [
      (OrderStatus.pending, 'Order placed', Icons.receipt_long_outlined),
      (OrderStatus.shipped, 'Shipped', Icons.local_shipping_outlined),
      (OrderStatus.delivered, 'Delivered', Icons.check_circle_outline),
    ];
    final current = steps.indexWhere((step) => step.$1 == order.orderStatus);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order #${order.id}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text('${order.city}, ${order.street}'),
            const SizedBox(height: 16),
            for (var i = 0; i < steps.length; i++)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  steps[i].$3,
                  color: i <= current ? AppColors.primaryColor : Colors.grey,
                ),
                title: Text(
                  steps[i].$2,
                  style: TextStyle(
                    fontWeight:
                        i == current ? FontWeight.bold : FontWeight.normal,
                    color: i <= current ? Colors.black : Colors.grey,
                  ),
                ),
                trailing: i <= current
                    ? Icon(Icons.check, color: AppColors.primaryColor)
                    : null,
              ),
          ],
        ),
      ),
    );
  }
}