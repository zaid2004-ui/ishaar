import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishaar/features/approval/view/approval_screen.dart';
import 'package:ishaar/features/main/view_model/state.dart';
import 'package:ishaar/features/notifications/view/notifications_screen.dart';
import 'package:ishaar/features/scheduled_notifications/view/scheduled_notifications_screen.dart';

class CubitMain extends Cubit<MainState> {
  CubitMain() : super(MainInitState());

  int navBarIndex = 0;

  int countCart = 0;
  List<Widget> page = [
    ScheduledNotificationsScreen(),
    NotificationsScreen(),
    ApprovalScreen(),
  ];

  void changeNavBarIndex({required int index}) {
    navBarIndex = index;
    emit(MainChangeNavBarIndexState());
  }
}
