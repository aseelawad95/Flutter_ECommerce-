import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/domain/entities/notification_entity.dart';

class NotificationTile extends StatelessWidget {
  final NotificationEntity item;

  const NotificationTile({super.key, required this.item});

  IconData get _icon {
    switch (item.type) {
      case NotificationType.orderApproved:
        return Icons.check_circle_outline;
      default:
        return Icons.notifications_none;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: item.isRead ? null : Colors.blue.withValues(alpha: 0.06),
      contentPadding: EdgeInsets.symmetric(horizontal: context.md),
      leading: Icon(_icon, size: context.r(24)),
      title: CustomText(
        text: item.title,
        fontSize: context.sp(15),
        fontWeight: item.isRead ? FontWeight.normal : FontWeight.bold,
      ),
      subtitle: CustomText(
        text: item.message,
        fontSize: context.sp(13),
      ),
      trailing: CustomText(
        text: _formatTime(item.createdAt),
        fontSize: context.sp(12),
        color: Theme.of(context).textTheme.bodySmall?.color,
      ),
    );
  }

  String _formatTime(DateTime date) {
    final diff = DateTime.now().difference(date);

    if (diff.inMinutes < 1) return 'now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    return '${date.day}/${date.month}/${date.year}';
  }
}