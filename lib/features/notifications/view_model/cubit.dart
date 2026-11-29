import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishaar/features/notifications/repo/notification_repo.dart';
import 'package:ishaar/features/notifications/view_model/state.dart';
import 'package:ishaar/model/notifications/respons/data_notification.dart';

class CubitNotification extends Cubit<StateNotifications> {
  CubitNotification() : super(InitStateNotifications());
  final repoNotificatiton = NotificationRepo();
  final scrollController = ScrollController();
  @override
  Future<void> close() {
    scrollController.dispose();
    return super.close();
  }

  final List<DataNotification> dataNotification = [];
  int _page = 1;

  bool hasNext = false;

  bool isLoadingMore = false;

  void init() {
    scrollController.addListener(_onScroll);
    getNotifications();
  }

  void _onScroll() {
    if (!scrollController.hasClients) return;
    final postion = scrollController.position;

    if (postion.pixels >= postion.maxScrollExtent - 200) {
      loadMore();
    }
  }

  Future<void> getNotifications() async {
    emit(LoadingStateNotifications());
    final result = await repoNotificatiton.getNotification(page: 1);
    if (isClosed) return;

    result.fold((e) => emit(ErrorStateNotifications(responseApiError: e)), (
      response,
    ) {
      _page = 1;
      dataNotification
        ..clear()
        ..addAll(response.data);

      hasNext = response.pagination.hasNext;

      emit(SuccessStateNotifications());
    });
  }

  Future<void> loadMore() async {
    if (isLoadingMore ||
        !hasNext ||
        state is LoadingStateNotifications ||
        state is ErrorStateNotifications) {
      return;
    }
    isLoadingMore = true;
    emit(LoadingMoreStateNotifications());
    final result = await repoNotificatiton.getNotification(page: _page + 1);
    if (isClosed) return;

    isLoadingMore = false;
    result.fold(
      (error) => emit(ErrorStateNotifications(responseApiError: error)),
      (response) {
        _page++;
        dataNotification.addAll(response.data);
        hasNext = response.pagination.hasNext;
        emit(SuccessStateNotifications());
      },
    );
  }
}
