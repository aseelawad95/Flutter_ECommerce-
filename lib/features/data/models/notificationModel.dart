import 'package:kashop/features/domain/entities/notification_entity.dart';

class NotificationModel {
  final int id;
  final String title;
  final String message;
  final int type;
  final bool isRead;
  final DateTime createdAt;

  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.isRead,
    required this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] as int,
      title: json['title'] as String? ?? '',
      message: json['message'] as String? ?? '',
      type: json['type'] as int? ?? 0,
      isRead: json['isRead'] as bool? ?? false,
      createdAt: _parseDate(json['createdAt'] as String),
    );
  }

  static DateTime _parseDate(String raw) {
    final hasZone = raw.endsWith('Z') || raw.contains('+');
    return DateTime.parse(hasZone ? raw : '${raw}Z').toLocal();
  }

  NotificationEntity toEntity() {
    return NotificationEntity(
      id: id,
      title: title,
      message: message,
      type: _mapType(type),
      isRead: isRead,
      createdAt: createdAt,
    );
  }

  static NotificationType _mapType(int value) {
    switch (value) {
      case 1:
        return NotificationType.orderApproved;
      default:
        return NotificationType.unknown;
    }
  }
}