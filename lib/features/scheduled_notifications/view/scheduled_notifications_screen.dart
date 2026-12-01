import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishaar/core/utils/widgets/custom_dilog_errore.dart';
import 'package:ishaar/features/scheduled_notifications/view/widget/category.dart';
import 'package:ishaar/features/scheduled_notifications/view/widget/list_scheduled.dart';
import 'package:ishaar/features/scheduled_notifications/view/widget/serch.dart';
import 'package:ishaar/features/scheduled_notifications/view_model/cubit.dart';
import 'package:ishaar/features/scheduled_notifications/view_model/state.dart';

class ScheduledNotificationsScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => CubitScheduledNotifications()..init(),
      child:
          BlocBuilder<CubitScheduledNotifications, StateScheduledNotifications>(
            builder: (BuildContext context, state) {
              final cubit = context.read<CubitScheduledNotifications>();

              if (state is LoadingStateScheduledNotifications) {
                return Center(child: CircularProgressIndicator());
              } else if (state is ErrorStateScheduledNotifications) {
                return CustomDilogErrore();
              }
              if (cubit.dataScheduledNotification.isEmpty) {
                return const Center(child: Text('No notifications'));
              }
              return Column(
                children: [
                  const SizedBox(height: 5),

                  SearchScheduled(),
                  const SizedBox(height: 20),
                  SizedBox(height: 50, child: CategoryScheduled()),

                  Expanded(child: ListviewScheduled()),
                ],
              );
            },
          ),
    );
  }
}
