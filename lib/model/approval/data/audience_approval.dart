import 'package:json_annotation/json_annotation.dart';
part 'audience_approval.g.dart';

@JsonSerializable()
class AudienceApproval {
  final int estimatedRecipients;

  AudienceApproval({required this.estimatedRecipients});
  factory AudienceApproval.fromJson(Map<String, dynamic> json) =>
      _$AudienceApprovalFromJson(json);
}
