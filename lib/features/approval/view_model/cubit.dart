import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishaar/features/approval/repo/repo_approval.dart';
import 'package:ishaar/features/approval/view_model/state.dart';
import 'package:ishaar/model/approval/aprov/respons_aprov.dart';
import 'package:ishaar/model/approval/respons_approval.dart';

class CubitApproval extends Cubit<StateApproval> {
  CubitApproval() : super(InitStateApproval());
  ResponsApproval? approvalResponse;
  ResponsAprov? approvResponse;

  final repoApproval = RepoApproval();
  Future<void> rejectApprovalNotification({required String id}) async {
    emit(RejectLoadingStateApproval(id: id));
    final result = await repoApproval.rejectApprovalNotification(id: id);
    if (isClosed) return;
    result.fold((e) => emit(RejectErrorStateApproval(responseApiError: e)), (
      respons,
    ) {
      approvResponse = respons;
      approvalResponse?.data.removeWhere((element) => element.id == id);

      emit(RejectSuccessStateApproval(message: respons.message));
    });
  }

  Future<void> approveApprovalNotification({required String id}) async {
    emit(ApproveLoadingStateApproval(id: id));
    final result = await repoApproval.approveApprovalNotification(id: id);
    if (isClosed) return;
    result.fold((e) => emit(ApproveErrorStateApproval(responseApiError: e)), (
      respons,
    ) {
      approvResponse = respons;
      approvalResponse?.data.removeWhere((element) => element.id == id);

      emit(ApproveSuccessStateApproval(message: respons.message));
    });
  }

  Future<void> getRefreshApprovalNotifications() async {
    final result = await repoApproval.getApprovalNotifications();
    if (isClosed) return;
    result.fold((e) => emit(ErrorStateApproval(responseApiError: e)), (
      respons,
    ) {
      approvalResponse = respons;
      emit(SuccessStateApproval());
    });
  }

  Future<void> getApprovalNotifications() async {
    emit(LoadingStateApproval());
    final result = await repoApproval.getApprovalNotifications();
    if (isClosed) return;
    result.fold((e) => emit(ErrorStateApproval(responseApiError: e)), (
      respons,
    ) {
      approvalResponse = respons;

      emit(SuccessStateApproval());
    });
  }
}
