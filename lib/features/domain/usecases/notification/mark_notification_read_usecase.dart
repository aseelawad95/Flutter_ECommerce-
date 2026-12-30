import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:kashop/core/usecase/usecase.dart';
import 'package:kashop/features/domain/repository/notifiction/notification_repo.dart';
import 'package:kashop/service_locator.dart';

class MarkNotificationAsReadUseCase
    implements UseCase<Either<Failure, Unit>, int> {
  @override
  Future<Either<Failure, Unit>> call({int? param}) async {
    return sl<NotificationRepository>().markAsRead(param!);
  }
}