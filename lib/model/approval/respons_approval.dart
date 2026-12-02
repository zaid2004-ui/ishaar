// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

import 'package:ishaar/model/approval/data/respons_data_approval.dart';

part 'respons_approval.g.dart';

@JsonSerializable()
class ResponsApproval {
  final bool success;
  List<ResponsDataApproval> data;
  final int count;
  ResponsApproval({
    required this.success,
    required this.data,
    required this.count,
  });

  factory ResponsApproval.fromJson(Map<String, dynamic> json) =>
      _$ResponsApprovalFromJson(json);
}
