import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ishaar/dependencies/api/api_dependency.dart';
import 'package:ishaar/model/erorr/response_api_error.dart';
import 'package:ishaar/model/notifications/respons/respons_notification.dart';

class ScheduledNotificationsUsecase {
  Future<Either<ResponseApiError, ResponsNotification>> getNotification({
    required int page,
    String? search,
    String? status,
    String? scope,
    String? messageType,
    String? approvalStatus,
  }) async {
    try {
      final respon = await ApiDependency.apiService.getNotification(
        page: page,
        status: status,
        scope: scope,
        messageType: messageType,
        approvalStatus: approvalStatus,
      );
      return Right(respon);
    } on DioException catch (e) {
      final data = e.response?.data;
      if (data is Map<String, dynamic>) {
        return Left(ResponseApiError.fromJson(data));
      }
      return Left(
        ResponseApiError(
          success: false,
          message: _messageFromType(e.type),
          errorCode: e.message,
        ),
      );
    } catch (e) {
      return Left(
        ResponseApiError(
          success: false,
          message: 'Something went wrong. Please try again.',
          errorCode: e.toString(),
        ),
      );
    }
  }

  String _messageFromType(DioExceptionType type) {
    switch (type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timed out. Please try again.';
      case DioExceptionType.connectionError:
        return 'No internet connection. Check your network.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }
}
