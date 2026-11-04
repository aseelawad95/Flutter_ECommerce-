import 'package:flutter/material.dart';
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
      tileColor: item.isRead ? null : Colors.blue.withOpacity(0.06),
      leading: Icon(_icon),
      title: Text(
        item.title,
        style: TextStyle(
          fontWeight: item.isRead ? FontWeight.normal : FontWeight.bold,
        ),
      ),
      subtitle: Text(item.message),
      trailing: Text(
        _formatTime(item.createdAt),
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }

  String _formatTime(DateTime d) {
    final diff = DateTime.now().difference(d);
    if (diff.inMinutes < 1) return 'now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    return '${d.day}/${d.month}/${d.year}';
  }
}