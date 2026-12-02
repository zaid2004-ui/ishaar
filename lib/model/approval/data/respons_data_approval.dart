import 'package:ishaar/model/approval/data/audience_approval.dart';
import 'package:ishaar/model/approval/data/provider_approval.dart';
import 'package:ishaar/model/approval/data/provider_status.dart';
import 'package:ishaar/model/approval/data/sendmod_approval.dart';
import 'package:ishaar/model/approval/data/template/template_approval.dart';
import 'package:ishaar/model/approval/data/testmode_approval.dart';
import 'package:ishaar/model/approval/data/timeline_approval.dart';
import 'package:json_annotation/json_annotation.dart';
part 'respons_data_approval.g.dart';

@JsonSerializable()
class ResponsDataApproval {
  final String id;
  final String title;
  final String scope;
  final String channel;
  final bool canTakeAction;
  final ProviderApproval provider;
  final TimelineApproval timeline;
  final TestmodeApproval testMode;
  final SendmodApproval sendMode;
  final ProviderStatus status;
  final AudienceApproval audience;
  final TemplateApproval template;

  ResponsDataApproval({
    required this.id,
    required this.title,
    required this.scope,
    required this.channel,
    required this.canTakeAction,
    required this.provider,
    required this.timeline,
    required this.testMode,
    required this.sendMode,
    required this.status,
    required this.audience,
    required this.template,
  });

  factory ResponsDataApproval.fromJson(Map<String, dynamic> json) =>
      _$ResponsDataApprovalFromJson(json);
}
