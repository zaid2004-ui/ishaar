// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';
part 'timeline_approval.g.dart';

@JsonSerializable()
class TimelineApproval {
  final DateTime createdAt;
  final DateTime? scheduledAt;
  TimelineApproval({required this.createdAt, this.scheduledAt});
  factory TimelineApproval.fromJson(Map<String, dynamic> json) =>
      _$TimelineApprovalFromJson(json);
}
