import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:kashop/features/domain/entities/notification_entity.dart';
import 'package:kashop/features/domain/usecases/notification/get_notification_usecase.dart';
import 'package:kashop/features/domain/usecases/notification/mark_notification_read_usecase.dart';
import 'package:kashop/service_locator.dart';

part 'get_notification_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  final GetNotificationsUseCase getNotificationsUseCase;

  NotificationsCubit(this.getNotificationsUseCase)
      : super(NotificationsInitial());

  Future<void> getNotifications() async {
    emit(NotificationsLoading());

    final result = await getNotificationsUseCase.call();

    result.fold(
      (failure) => emit(NotificationsError(failure.message.toString())),
      (notifications) => emit(NotificationsLoaded(notifications)),
    );
  }

  Future<void> refresh() async {
    final result = await getNotificationsUseCase.call();
    result.fold(
      (failure) => debugPrint('CUBIT refresh failed: ${failure.message}'),
      (notifications) => emit(NotificationsLoaded(notifications)),
    );
  }

  Future<void> markAsRead(int id) async {
    final result = await sl<MarkNotificationAsReadUseCase>().call(param: id);

    await result.fold(
      (failure) async => debugPrint('CUBIT markAsRead failed: ${failure.message}'),
      (_) => refresh(),
    );
  }

  void addIncoming(NotificationEntity notification) {
    debugPrint('CUBIT addIncoming: ${notification.id}');
    final current = state;
    final list = current is NotificationsLoaded
        ? current.notifications
        : <NotificationEntity>[];

    if (list.any((n) => n.id == notification.id)) {
      debugPrint('CUBIT addIncoming: duplicate, skipped');
      return;
    }

    emit(NotificationsLoaded([notification, ...list]));
  }
}