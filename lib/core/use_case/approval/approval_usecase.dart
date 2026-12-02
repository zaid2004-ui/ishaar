import 'package:dartz/dartz.dart';
import 'package:ishaar/dependencies/api/api_dependency.dart';
import 'package:ishaar/model/approval/respons_approval.dart';
import 'package:ishaar/model/erorr/response_api_error.dart';

class ApprovalUsecase {
  Future<Either<ResponseApiError, ResponsApproval>>
  getApprovalNotifications() async {
    try {
      final respons = await ApiDependency.apiService.getApprovalNotifications();
      return Right(respons);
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
}
