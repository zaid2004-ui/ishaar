import 'package:ishaar/model/erorr/response_api_error.dart';

abstract class StateScheduledNotifications {}

class InitStateScheduledNotifications extends StateScheduledNotifications {}

class LoadingStateScheduledNotifications extends StateScheduledNotifications {}

class SuccessStateScheduledNotifications extends StateScheduledNotifications {}

class LoadingMoreStateScheduledNotifications
    extends StateScheduledNotifications {}

class ErrorStateScheduledNotifications extends StateScheduledNotifications {
  final ResponseApiError responseApiError;
  ErrorStateScheduledNotifications({required this.responseApiError});
}

class LoadMoreErrorStateScheduledNotifications
    extends StateScheduledNotifications {
  final ResponseApiError responseApiError;
  LoadMoreErrorStateScheduledNotifications({required this.responseApiError});
}
