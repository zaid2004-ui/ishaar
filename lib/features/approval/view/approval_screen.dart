import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishaar/core/utils/widgets/custom_dilog_errore.dart';
import 'package:ishaar/core/utils/widgets/custom_sucsess_dilog.dart';
import 'package:ishaar/features/approval/view/widget/approval_card.dart';
import 'package:ishaar/features/approval/view_model/cubit.dart';
import 'package:ishaar/features/approval/view_model/state.dart';

class ApprovalScreen extends StatelessWidget {
  const ApprovalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) =>
          CubitApproval()..getApprovalNotifications(),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),

          child: BlocConsumer<CubitApproval, StateApproval>(
            listener: (BuildContext context, state) {
              if (state is ApproveSuccessStateApproval) {
                CustomSucsessDilog.showProSuccessDialog(
                  context: context,
                  title: 'Success',
                  description: state.message,
                  onPressed: () => Navigator.pop(context),
                );
              } else if (state is ApproveErrorStateApproval) {
                CustomDilogErrore.customDialogErorre(
                  context: context,
                  title: 'Error',
                  description:
                      state.responseApiError.message ?? 'Something went wrong.',
                  onPressed: () => Navigator.pop(context),
                );
              } else if (state is RejectSuccessStateApproval) {
                CustomSucsessDilog.showProSuccessDialog(
                  context: context,
                  title: 'Success',
                  description: state.message,
                  onPressed: () => Navigator.pop(context),
                );
              } else if (state is RejectErrorStateApproval) {
                CustomDilogErrore.customDialogErorre(
                  context: context,
                  title: 'Error',
                  description:
                      state.responseApiError.message ?? 'Something went wrong.',
                  onPressed: () => Navigator.pop(context),
                );
              }
            },

            builder: (BuildContext context, state) {
              final cubit = context.read<CubitApproval>();
              if (state is LoadingStateApproval) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is ErrorStateApproval) {
                return Center(
                  child: Text(
                    state.responseApiError.message ?? 'Something went wrong.',
                  ),
                );
              }
              if (cubit.approvalResponse?.data.isEmpty ?? true) {
                return const Center(child: Text('No notifications'));
              } else {
                return ListView.builder(
                  itemCount: cubit.approvalResponse?.data.length ?? 0,
                  itemBuilder: (context, index) {
                    return ApprovalCard(
                      item: cubit.approvalResponse!.data[index],
                      onTap: () {},
                      onApprove: () {
                        cubit.approveApprovalNotification(
                          id: cubit.approvalResponse!.data[index].id,
                        );
                      },
                      onReject: () {
                        cubit.rejectApprovalNotification(
                          id: cubit.approvalResponse!.data[index].id,
                        );
                      },
                    );
                  },
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
