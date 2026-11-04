import 'package:flutter/foundation.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:kashop/core/network/dio_client.dart';
import 'package:kashop/features/data/source/local_notification_service.dart';
import 'package:kashop/service_locator.dart';

class FcmService {
   FcmService._();
  static final FcmService instance = FcmService._();
  bool _initialized = false;

  final _messaging = FirebaseMessaging.instance;


  Future<void> init({
    required String deviceTokenUrl,
    required void Function() onMessage,
  }) async {
     if (_initialized) return;
    _initialized = true;
    await _messaging.requestPermission();

    await _sendTokenToServer(deviceTokenUrl);
    _messaging.onTokenRefresh.listen((_) => _sendTokenToServer(deviceTokenUrl));

    FirebaseMessaging.onMessage.listen((message) {
      debugPrint('FCM foreground: ${message.notification?.title}');
      onMessage();

      final n = message.notification;
      if (n != null) {
        LocalNotificationService.instance.show(
          id: message.hashCode,
          title: n.title ?? '',
          body: n.body ?? '',
        );
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((_) {
      onMessage();
      openNotificationsPage();
    });

    final initial = await _messaging.getInitialMessage();
    if (initial != null) {
      onMessage();
      Future.delayed(const Duration(milliseconds: 500), openNotificationsPage);
    }
  }

  Future<void> _sendTokenToServer(String url) async {
    final token = await _messaging.getToken();
    debugPrint('FCM token: $token');
    if (token == null) return;
    try {
      await sl<DioClient>().post(url, data: {'token': token});
      debugPrint('FCM token sent to server');
    } catch (e) {
      debugPrint('FCM send token error: $e');
    }
  }
}