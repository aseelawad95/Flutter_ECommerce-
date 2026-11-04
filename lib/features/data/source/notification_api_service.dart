import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:kashop/core/constants/api_urls.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/network/dio_client.dart';
import 'package:kashop/features/data/models/notificationModel.dart';
import 'package:kashop/service_locator.dart';

abstract class NotificationApiService {
  Future<Either<Failure, List<NotificationModel>>> getNotifications();
}

class NotificationApiServiceImp extends NotificationApiService {
  @override
  Future<Either<Failure, List<NotificationModel>>> getNotifications() async {
    debugPrint('NOTIF api service called');
    try {
      final response = await sl<DioClient>().get(ApiUrls.notifications);
      debugPrint('NOTIF status: ${response.statusCode}');
      debugPrint('NOTIF data: ${response.data}');

      final raw = response.data is List ? response.data : response.data['data'];

      final notifications = (raw as List)
          .map((json) => NotificationModel.fromJson(json))
          .toList();

      return Right(notifications);
    } on DioException catch (e) {
      debugPrint(
          'NOTIF dio error: ${e.type} | status: ${e.response?.statusCode} | data: ${e.response?.data}');
      return Left(ServerFailure(_extractMessage(e)));
    } catch (e, st) {
      debugPrint('NOTIF parse error: $e\n$st');
      return Left(ServerFailure(e.toString()));
    }
  }

  String _extractMessage(DioException e) {
    final data = e.response?.data;

    if (data is Map && data['message'] != null) {
      return data['message'].toString();
    }
    if (data is String && data.isNotEmpty) {
      return data;
    }

    final status = e.response?.statusCode;
    if (status != null) return 'Request failed with status $status';

    return e.message ?? 'Unknown error';
  }
}