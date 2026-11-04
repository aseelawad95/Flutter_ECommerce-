import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/domain/entities/notification_entity.dart';
import 'package:kashop/features/domain/repository/notifiction/notification_repo.dart';
import 'package:kashop/service_locator.dart';

class GetNotificationsUseCase
    implements UseCase<Either<Failure, List<NotificationEntity>>, void> {
  @override
  Future<Either<Failure, List<NotificationEntity>>> call({void param}) async {
    return sl<NotificationRepository>().getNotifications();
  }
}