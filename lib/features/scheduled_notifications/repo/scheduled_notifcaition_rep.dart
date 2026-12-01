import 'package:dartz/dartz.dart';
import 'package:ishaar/core/use_case/scheduled_notifications/scheduled_notifications_usecase.dart';
import 'package:ishaar/model/erorr/response_api_error.dart';
import 'package:ishaar/model/shedueld_notifications/respons_sheduled_notificaions.dart';

class ScheduledNotifcaitionRep {
  final scheduledNotificationUseCase = ScheduledNotificationsUsecase();

  Future<Either<ResponseApiError, ResponsSheduledNotificaions>>
  getSheduledNotification({required int page}) async {
    return await scheduledNotificationUseCase.getScheduledNotifications(
      page: page,
    );
  }
}
