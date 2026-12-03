import 'package:json_annotation/json_annotation.dart';
part 'request_reject.g.dart';

@JsonSerializable()
class RequestReject {
  final String rejectionReason;

  RequestReject({required this.rejectionReason});

  factory RequestReject.fromJson(Map<String, dynamic> json) =>
      _$RequestRejectFromJson(json);

  Map<String, dynamic> toJson() => _$RequestRejectToJson(this);
}
