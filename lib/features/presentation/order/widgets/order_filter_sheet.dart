import 'package:flutter/material.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/features/domain/entities/order_status.dart';

typedef OrderFilterChoice = ({OrderStatus? status});

String orderStatusLabel(OrderStatus status) =>
    '${status.name[0].toUpperCase()}${status.name.substring(1)}';

({IconData icon, Color color}) _statusStyle(OrderStatus? status) {
  return switch (status?.name.toLowerCase()) {
    null => (icon: Icons.apps_rounded, color: AppColors.primaryColor),
    'pending' => (icon: Icons.schedule_rounded, color: Colors.orange),
    'approved' || 'confirmed' || 'processing' => (
        icon: Icons.inventory_2_outlined,
        color: Colors.blue
      ),
    'shipped' => (icon: Icons.local_shipping_outlined, color: Colors.indigo),
    'delivered' || 'completed' => (
        icon: Icons.check_circle_outline_rounded,
        color: Colors.green
      ),
    'cancelled' || 'canceled' => (
        icon: Icons.cancel_outlined,
        color: Colors.red
      ),
    _ => (icon: Icons.receipt_long_outlined, color: Colors.blueGrey),
  };
}

class OrderFilterSheet extends StatelessWidget {
  final OrderStatus? selected;

  const OrderFilterSheet({super.key, this.selected});

  static Future<OrderFilterChoice?> show(
    BuildContext context, {
    OrderStatus? selected,
  }) {
    return showModalBottomSheet<OrderFilterChoice>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => OrderFilterSheet(selected: selected),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Filter Orders',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Choose an order status',
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                IconButton.filledTonal(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _option(context, 'All orders', null),
            for (final status in OrderStatus.values)
              _option(context, orderStatusLabel(status), status),
          ],
        ),
      ),
    );
  }

  Widget _option(BuildContext context, String label, OrderStatus? status) {
    final isSelected = selected == status;
    final style = _statusStyle(status);
    final radius = BorderRadius.circular(16);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: isSelected
            ? style.color.withValues(alpha: 0.06)
            : const Color(0xFFF7F8FA),
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: isSelected ? style.color : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: () => Navigator.pop(context, (status: status)),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: style.color.withValues(alpha: 0.14),
                  child: Icon(style.icon, color: style.color, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                ),
                Icon(
                  isSelected
                      ? Icons.check_circle_rounded
                      : Icons.circle_outlined,
                  color: isSelected ? style.color : Colors.grey.shade400,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}