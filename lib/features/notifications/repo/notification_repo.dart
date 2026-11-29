import 'package:dartz/dartz.dart';
import 'package:ishaar/core/use_case/scheduled_notifications/scheduled_notifications_usecase.dart';
import 'package:ishaar/model/erorr/response_api_error.dart';
import 'package:ishaar/model/notifications/respons/respons_notification.dart';

class NotificationRepo {
  final scheduledNotificationsUsecase = ScheduledNotificationsUsecase();

  Future<Either<ResponseApiError, ResponsNotification>> getNotification({
    required int page,
    String? search,
    String? status,
    String? scope,
    String? messageType,
    String? approvalStatus,
  }) async {
    return await scheduledNotificationsUsecase.getNotification(
      page: page,
      search: search,
      status: status,
      scope: scope,
      messageType: messageType,
      approvalStatus: approvalStatus,
    );
  }
}
