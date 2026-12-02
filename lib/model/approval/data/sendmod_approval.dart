import 'package:json_annotation/json_annotation.dart';
part 'sendmod_approval.g.dart';

@JsonSerializable()
class SendmodApproval {
  final String type;
  final bool isRecurring;
  final String? recurringPattern;

  SendmodApproval({
    required this.type,
    required this.isRecurring,
    required this.recurringPattern,
  });

  factory SendmodApproval.fromJson(Map<String, dynamic> json) =>
      _$SendmodApprovalFromJson(json);
}
