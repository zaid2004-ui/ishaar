import 'package:dio/dio.dart';
import 'package:ishaar/core/constant/endpoint.dart';
import 'package:ishaar/model/approval/aprov/respons_aprov.dart';
import 'package:ishaar/model/approval/respons_approval.dart';
import 'package:ishaar/model/login/request_login.dart';
import 'package:ishaar/model/login/response_login.dart';
import 'package:ishaar/model/notifications/respons/respons_notification.dart';
import 'package:ishaar/model/otp/request_otp.dart';
import 'package:ishaar/model/otp/response_otp.dart';
import 'package:ishaar/model/reject/request_reject.dart';
import 'package:ishaar/model/shedueld_notifications/respons_sheduled_notificaions.dart';
import 'package:retrofit/retrofit.dart';

part 'api_services.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio) = _ApiService;

  @POST(Endpoint.login)
  Future<ResponseLogin> login({@Body() required RequestLogin requestLogin});

  @POST(Endpoint.validateOtp)
  Future<ResponseOtp> validateOtp({@Body() required RequestOtp requestOtp});

  @GET(Endpoint.notifications)
  Future<ResponsNotification> getNotification({
    @Query('page') required int page,
    @Query('limit') int limit = 50,
    @Query('search') String? search,
    @Query('status') String? status,
    @Query('scope') String? scope,
    @Query('messageType') String? messageType,
    @Query('approvalStatus') String? approvalStatus,
  });

  @GET(Endpoint.scheduledNotifications)
  Future<ResponsSheduledNotificaions> getScheduledNotifications({
    @Query('page') required int page,
  });

  @GET(Endpoint.approvalNotifications)
  Future<ResponsApproval> getApprovalNotifications();

  @POST(Endpoint.approveApprovalNotification)
  Future<ResponsAprov> approveApprovalNotification({
    @Path('id') required String id,
    @Body() Map<String, dynamic> body = const {},
  });
  @POST(Endpoint.rejectApprovalNotification)
  Future<ResponsAprov> rejectApprovalNotification({
    @Path('id') required String id,
    @Body() required RequestReject body,
  });
}
