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
            builder: (context, state) {
              final cubit = context.read<CubitNotification>();

              if (state is LoadingStateNotifications) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is ErrorStateNotifications) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        state.responseApiError.message ??
                            'Something went wrong.',
                      ),
                      ElevatedButton(
                        onPressed: () => cubit.getNotifications(),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              if (cubit.dataNotification.isEmpty) {
                return const Center(child: Text('No notifications'));
              }

              return Column(
                children: [
                  const SizedBox(height: 5),
                  Search(),
                  const SizedBox(height: 20),
                  SizedBox(height: 50, child: Category()),
                  const SizedBox(height: 10),
                  Expanded(child: ListviewNotification()),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
