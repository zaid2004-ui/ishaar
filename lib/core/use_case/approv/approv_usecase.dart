import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:ishaar/dependencies/api/api_dependency.dart';
import 'package:ishaar/model/approval/aprov/respons_aprov.dart';
import 'package:ishaar/model/erorr/response_api_error.dart';

class ApprovUsecase {
  Future<Either<ResponseApiError, ResponsAprov>> approveApprovalNotification({
    required String id,
  }) async {
    try {
      final respons = await ApiDependency.apiService
          .approveApprovalNotification(id: id);
      return Right(respons);
    } catch (e) {
      debugPrint('APPROVE ERROR: $e');

      if (e is DioException) {
        final data = e.response?.data;

        // السيرفر رد بـ error على شكل JSON
        if (data is Map<String, dynamic>) {
          debugPrint('BODY: ${e.response?.data}');
          return Left(ResponseApiError.fromJson(data));
        }

        // ما في رد من السيرفر (نت مقطوع، timeout...) أو الرد مش JSON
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
