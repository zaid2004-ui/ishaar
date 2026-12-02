import 'package:json_annotation/json_annotation.dart';
part 'provider_approval.g.dart';

@JsonSerializable()
class ProviderApproval {
  final String name;

  ProviderApproval({required this.name});

  factory ProviderApproval.fromJson(Map<String, dynamic> json) =>
      _$ProviderApprovalFromJson(json);
}
