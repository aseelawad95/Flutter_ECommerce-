import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:kashop/core/navigation/app_navigator.dart';
import 'package:kashop/features/presentation/notification/pages/notifications_page.dart';

void openNotificationsPage() {
  navigatorKey.currentState?.push(
    MaterialPageRoute(builder: (_) => const NotificationsPage()),
  );
}

class LocalNotificationService {
  LocalNotificationService._();
  static final LocalNotificationService instance = LocalNotificationService._();

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  String? _lastKey;
  DateTime? _lastShownAt;

  static const _channel = AndroidNotificationChannel(
    'kashop_high_channel',
    'Kashop Notifications',
    importance: Importance.max,
  );

  Future<void> init() async {
    if (_initialized) return;

    await _plugin.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
      onDidReceiveNotificationResponse: (_) => openNotificationsPage(),
    );

    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await android?.createNotificationChannel(_channel);
    final granted = await android?.requestNotificationsPermission();
    debugPrint('LOCAL NOTIF permission granted: $granted');

    _initialized = true;
  }

  Future<void> show({
    required int id,
    required String title,
    required String body,
  }) async {
    final key = '$title|$body';
    final now = DateTime.now();
    if (_lastKey == key &&
        _lastShownAt != null &&
        now.difference(_lastShownAt!).inSeconds < 5) {
      debugPrint('LOCAL NOTIF skipped (duplicate)');
      return;
    }
    _lastKey = key;
    _lastShownAt = now;

    debugPrint('LOCAL NOTIF show: $title');

    await _plugin.show(
      id,
      title,
      body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          importance: Importance.max,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(),
      ),
    );
  }
}