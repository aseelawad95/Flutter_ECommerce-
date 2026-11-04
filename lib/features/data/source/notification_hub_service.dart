import 'package:flutter/foundation.dart';
import 'package:kashop/features/domain/entities/notification_entity.dart';
import 'package:signalr_netcore/signalr_client.dart';
import 'package:kashop/features/data/models/notificationModel.dart';

class NotificationHubService {
  HubConnection? _connection;

  final String hubUrl;
  final Future<String?> Function() getToken;
  final void Function(NotificationEntity) onNotification;
  final void Function() onFallbackRefresh;

  NotificationHubService({
    required this.hubUrl,
    required this.getToken,
    required this.onNotification,
    required this.onFallbackRefresh,
  });

  Future<void> connect() async {
    debugPrint('SIGNALR connecting to: $hubUrl');
    if (_connection?.state == HubConnectionState.Connected) return;

    _connection = HubConnectionBuilder()
        .withUrl(
          hubUrl,
          options: HttpConnectionOptions(
            accessTokenFactory: () async {
              final token = await getToken();
              debugPrint('SIGNALR token is ${token == null ? "NULL" : "found"}');
              return token ?? '';
            },
          ),
        )
        .withAutomaticReconnect()
        .build();

    _connection!.on('ReceiveNotification', (args) {
      debugPrint('SIGNALR received: $args');
      try {
        final json = Map<String, dynamic>.from(args![0] as Map);
        onNotification(NotificationModel.fromJson(json).toEntity());
      } catch (e) {
        debugPrint('SIGNALR parse error: $e');
        onFallbackRefresh();
      }
    });

    _connection!.onclose(({error}) => debugPrint('SIGNALR closed: $error'));
    _connection!.onreconnecting(({error}) => debugPrint('SIGNALR reconnecting: $error'));
    _connection!.onreconnected(({connectionId}) {
      debugPrint('SIGNALR reconnected');
      onFallbackRefresh();
    });

    try {
      await _connection!.start();
      debugPrint('SIGNALR connected');
    } catch (e) {
      debugPrint('SIGNALR connect error: $e');
    }
  }

  Future<void> disconnect() async {
    await _connection?.stop();
    _connection = null;
  }
}