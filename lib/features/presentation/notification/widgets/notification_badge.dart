import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/features/presentation/notification/bloc/get_notification_cubit.dart';
import 'package:kashop/features/presentation/notification/pages/notifications_page.dart';

class NotificationBadge extends StatelessWidget {
  const NotificationBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        final count = state is NotificationsLoaded ? state.unreadCount : 0;

        return IconButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NotificationsPage()),
          ),
          icon: Badge(
            isLabelVisible: count > 0,
            label: CustomText(
              text: count > 99 ? '99+' : '$count',
              fontSize: context.sp(11),
            ),
            child: Icon(Icons.notifications_outlined, size: context.r(24)),
          ),
        );
      },
    );
  }
}