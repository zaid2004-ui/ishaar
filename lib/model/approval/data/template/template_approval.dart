import 'package:ishaar/model/approval/data/template/message.dart';
import 'package:json_annotation/json_annotation.dart';

part 'template_approval.g.dart';

@JsonSerializable()
class TemplateApproval {
  final Message message;

  TemplateApproval({required this.message});
  factory TemplateApproval.fromJson(Map<String, dynamic> json) =>
      _$TemplateApprovalFromJson(json);
}
