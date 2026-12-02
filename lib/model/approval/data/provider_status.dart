import 'package:json_annotation/json_annotation.dart';
part 'provider_status.g.dart';

@JsonSerializable()
class ProviderStatus {
  final String approval;

  ProviderStatus({required this.approval});

  factory ProviderStatus.fromJson(Map<String, dynamic> json) =>
      _$ProviderStatusFromJson(json);
}
