import 'package:ishaar/model/erorr/response_api_error.dart';

abstract class StateNotifications {}

class InitStateNotifications extends StateNotifications {}

class LoadingStateNotifications extends StateNotifications {}

class SuccessStateNotifications extends StateNotifications {}

class LoadingMoreStateNotifications extends StateNotifications {}

class ErrorStateNotifications extends StateNotifications {
  final ResponseApiError responseApiError;
  ErrorStateNotifications({required this.responseApiError});
}

class LoadMoreErrorStateNotifications extends StateNotifications {
  final ResponseApiError responseApiError;
  LoadMoreErrorStateNotifications({required this.responseApiError});
}
