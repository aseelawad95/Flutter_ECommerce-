import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/features/data/source/notification_api_service.dart';
import 'package:kashop/features/domain/entities/notification_entity.dart';
import 'package:kashop/features/domain/repository/notifiction/notification_repo.dart';

class NotificationRepositoryImpl extends NotificationRepository {
  final NotificationApiService notificationApiService;
  NotificationRepositoryImpl(this.notificationApiService);

  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications() async {
    final result = await notificationApiService.getNotifications();

    return result.fold(
      (failure) => Left(failure),
      (models) => Right(models.map((m) => m.toEntity()).toList()),
    );
  }

  @override
  Future<Either<Failure, Unit>> markAsRead(int id) {
    return notificationApiService.markAsRead(id);
  }
}