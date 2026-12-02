import 'package:json_annotation/json_annotation.dart';
part 'testmode_approval.g.dart';

@JsonSerializable()
class TestmodeApproval {
  final bool enabled;

  TestmodeApproval({required this.enabled});
  factory TestmodeApproval.fromJson(Map<String, dynamic> json) =>
      _$TestmodeApprovalFromJson(json);
}
