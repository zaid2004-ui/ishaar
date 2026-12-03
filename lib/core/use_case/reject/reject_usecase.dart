import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:ishaar/dependencies/api/api_dependency.dart';
import 'package:ishaar/model/approval/aprov/respons_aprov.dart';
import 'package:ishaar/model/erorr/response_api_error.dart';
import 'package:ishaar/model/reject/request_reject.dart';

class RejectUsecase {
  Future<Either<ResponseApiError, ResponsAprov>> rejectApprovalNotification({
    required String id,
  }) async {
    try {
      final respons = await ApiDependency.apiService.rejectApprovalNotification(
        id: id,
        body: RequestReject(rejectionReason: 'test'),
      );
      return Right(respons);
    } catch (e) {
      debugPrint('REJECT ERROR: $e');

      if (e is DioException) {
        final data = e.response?.data;

        if (data is Map<String, dynamic>) {
          debugPrint('BODY: ${e.response?.data}');
          return Left(ResponseApiError.fromJson(data));
        }

        return Left(
          ResponseApiError(
            success: false,
            message: _messageFromType(e.type),
            errorCode: e.message,
          ),
        );
      }
      return Left(
        ResponseApiError(
          success: false,
          message: 'Something went wrong. Please try again.',
          errorCode: e.toString(),
        ),
      );
    }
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
