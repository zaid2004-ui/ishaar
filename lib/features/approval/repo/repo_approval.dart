import 'package:dartz/dartz.dart';
import 'package:ishaar/core/use_case/approv/approv_usecase.dart';
import 'package:ishaar/core/use_case/approval/approval_usecase.dart';
import 'package:ishaar/core/use_case/reject/reject_usecase.dart';
import 'package:ishaar/model/approval/aprov/respons_aprov.dart';
import 'package:ishaar/model/approval/respons_approval.dart';
import 'package:ishaar/model/erorr/response_api_error.dart';

class RepoApproval {
  final approvalUsecase = ApprovalUsecase();
  final approvUsecase = ApprovUsecase();
  final rejectUsecase = RejectUsecase();

  Future<Either<ResponseApiError, ResponsApproval>>
  getApprovalNotifications() async {
    return await approvalUsecase.getApprovalNotifications();
  }

  Future<Either<ResponseApiError, ResponsAprov>> approveApprovalNotification({
    required String id,
  }) async {
    return await approvUsecase.approveApprovalNotification(id: id);
  }

  Future<Either<ResponseApiError, ResponsAprov>> rejectApprovalNotification({
    required String id,
  }) async {
    return await rejectUsecase.rejectApprovalNotification(id: id);
  }
}
