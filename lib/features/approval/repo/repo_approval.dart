import 'package:dartz/dartz.dart';
import 'package:ishaar/core/use_case/approval/approval_usecase.dart';
import 'package:ishaar/model/approval/respons_approval.dart';
import 'package:ishaar/model/erorr/response_api_error.dart';

class RepoApproval {
  final approvalUsecase = ApprovalUsecase();

  Future<Either<ResponseApiError, ResponsApproval>>
  getApprovalNotifications() async {
    return await approvalUsecase.getApprovalNotifications();
  }
}
