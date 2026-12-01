import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishaar/features/scheduled_notifications/repo/scheduled_notifcaition_rep.dart';
import 'package:ishaar/features/scheduled_notifications/view_model/state.dart';
import 'package:ishaar/model/shedueld_notifications/respons_data_sheduled_notification.dart';

class CubitScheduledNotifications extends Cubit<StateScheduledNotifications> {
  CubitScheduledNotifications() : super(InitStateScheduledNotifications());

  final repScheduledNotifications = ScheduledNotifcaitionRep();
  final scrollController = ScrollController();

  @override
  Future<void> close() {
    scrollController.dispose();
    return super.close();
  }

  final List<ResponsDataSheduledNotification> dataScheduledNotification = [];
  int _page = 1;

  bool hasNext = false;

  bool isLoadingMore = false;

  void init() {
    scrollController.addListener(_onScroll);
    getSheduledNotifications();
  }

  void _onScroll() {
    if (!scrollController.hasClients) return;
    final postion = scrollController.position;

    if (postion.pixels >= postion.maxScrollExtent - 200) {
      loadMore();
    }
  }

  Future<void> getSheduledNotifications() async {
    emit(LoadingStateScheduledNotifications());
    final result = await repScheduledNotifications.getSheduledNotification(
      page: 1,
    );
    if (isClosed) return;
    result.fold(
      (e) => emit(ErrorStateScheduledNotifications(responseApiError: e)),
      (respons) {
        _page = 1;
        dataScheduledNotification
          ..clear()
          ..addAll(respons.data);
        hasNext = respons.pagination.hasNext;
        emit(SuccessStateScheduledNotifications());
      },
    );
  }

  Future<void> loadMore() async {
    if (isLoadingMore ||
        !hasNext ||
        state is LoadingStateScheduledNotifications ||
        state is ErrorStateScheduledNotifications) {
      return;
    }
    isLoadingMore = true;
    emit(LoadingStateScheduledNotifications());
    final result = await repScheduledNotifications.getSheduledNotification(
      page: _page + 1,
    );
    if (isClosed) return;
    isLoadingMore = true;
    result.fold(
      (e) => emit(ErrorStateScheduledNotifications(responseApiError: e)),
      (respons) {
        isLoadingMore = false;
        _page++;
        dataScheduledNotification.addAll(respons.data);
        hasNext = respons.pagination.hasNext;
        emit(SuccessStateScheduledNotifications());
      },
    );
  }
}
