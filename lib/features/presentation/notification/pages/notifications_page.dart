import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/presentation/notification/bloc/get_notification_cubit.dart';
import 'package:kashop/features/presentation/notification/widgets/notification_title.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        title: CustomText(
          text: 'Notifications',
          fontSize: context.sp(20),
          fontWeight: FontWeight.bold,
        ),
      ),
      body: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (context, state) {
          if (state is NotificationsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is NotificationsError) {
            return _error(context, state.message);
          }

          if (state is! NotificationsLoaded) return const SizedBox.shrink();

          if (state.notifications.isEmpty) {
            return Center(
              child: CustomText(
                text: 'No notifications yet',
                fontSize: context.sp(14),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () =>
                context.read<NotificationsCubit>().getNotifications(),
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: state.notifications.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (_, index) =>
                  NotificationTile(item: state.notifications[index]),
            ),
          );
        },
      ),
    );
  }

  Widget _error(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(context.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomText(
              text: message,
              fontSize: context.sp(14),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: context.h(12)),
            ElevatedButton(
              onPressed: () =>
                  context.read<NotificationsCubit>().getNotifications(),
              child: CustomText(text: 'Retry', fontSize: context.sp(14)),
            ),
          ],
        ),
      ),
    );
  }
}