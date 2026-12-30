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
  Future<Either<Failure, Unit>> markAsRead(int id);
}

class NotificationApiServiceImp extends NotificationApiService {
  @override
  Future<Either<Failure, List<NotificationModel>>> getNotifications() async {
    try {
      final response = await sl<DioClient>().get(ApiUrls.notifications);

      final raw = response.data is List ? response.data : response.data['data'];

      final notifications = (raw as List)
          .map((json) => NotificationModel.fromJson(json))
          .toList();

      return Right(notifications);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractMessage(e)));
    } catch (e, st) {
      debugPrint('NOTIF parse error: $e\n$st');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> markAsRead(int id) async {
    try {
      await sl<DioClient>().put('${ApiUrls.notifications}/$id/read');
      return const Right(unit);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractMessage(e)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  String _extractMessage(DioException e) {
    final data = e.response?.data;

    if (data is Map && data['message'] != null) {
      return data['message'].toString();
    }
    if (data is String && data.isNotEmpty) return data;

    final status = e.response?.statusCode;
    if (status != null) return 'Request failed with status $status';

    return e.message ?? 'Unknown error';
  }
}