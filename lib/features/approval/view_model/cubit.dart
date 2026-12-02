import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishaar/features/approval/repo/repo_approval.dart';
import 'package:ishaar/features/approval/view_model/state.dart';
import 'package:ishaar/model/approval/respons_approval.dart';

class CubitApproval extends Cubit<StateApproval> {
  CubitApproval() : super(InitStateApproval());
  ResponsApproval? approvalResponse;
  final repoApproval = RepoApproval();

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
