import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishaar/features/notifications/view/widget/category.dart';
import 'package:ishaar/features/notifications/view/widget/listview_notification.dart';
import 'package:ishaar/features/notifications/view/widget/search.dart';
import 'package:ishaar/features/notifications/view_model/cubit.dart';
import 'package:ishaar/features/notifications/view_model/state.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => CubitNotification()..init(),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          // بدّل NotificationsState باسم الـ abstract class عندك
          child: BlocBuilder<CubitNotification, StateNotifications>(
            builder: (BuildContext context, state) {
              final cubit = context.read<CubitNotification>();

              Widget content;
              if (state is LoadingStateNotifications) {
                // أول تحميل
                content = const Center(child: CircularProgressIndicator());
              } else if (state is ErrorStateNotifications) {
                // فشل أول تحميل
                content = Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        state.responseApiError.message ??
                            'Something went wrong.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () => cubit.getNotifications(),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              } else if (cubit.dataNotification.isEmpty) {
                content = const Center(child: Text('No notifications'));
              } else {
                content = ListviewNotification();
              }

              return Column(
                children: [
                  //search
                  Search(),
                  const SizedBox(height: 20),

                  // category (status)
                  SizedBox(height: 50, child: Category()),
                  const SizedBox(height: 10),

                  // list (هو اللي بيعمل scroll)
                  Expanded(child: content),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
