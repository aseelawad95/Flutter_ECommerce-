import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/features/domain/usecases/notification/get_notification_usecase.dart';
import 'package:kashop/features/domain/usecases/notification/mark_notification_read_usecase.dart';
import 'package:kashop/features/presentation/notification/bloc/get_notification_cubit.dart';

import 'package:kashop/service_locator.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  final GetNotificationsUseCase getNotificationsUseCase;

  NotificationsCubit(this.getNotificationsUseCase)
      : super(NotificationsInitial());

  Future<void> getNotifications({bool showLoading = true}) async {
    if (showLoading) emit(NotificationsLoading());

    final result = await getNotificationsUseCase.call();

    result.fold(
      (failure) => emit(NotificationsError(failure.message)),
      (notifications) => emit(NotificationsLoaded(notifications)),
    );
  }

  Future<void> markAsRead(int id) async {
    final result = await sl<MarkNotificationAsReadUseCase>().call(param: id);

    await result.fold(
      (failure) async => debugPrint('markAsRead error: ${failure.message}'),
      (_) => getNotifications(showLoading: false),
    );
  }
}