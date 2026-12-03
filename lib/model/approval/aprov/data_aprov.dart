import 'package:json_annotation/json_annotation.dart';
part 'data_aprov.g.dart';

@JsonSerializable()
class DataAprov {
  @JsonKey(name: '_id')
  final String id;
  final String approvalStatus;

  DataAprov({required this.id, required this.approvalStatus});

  factory DataAprov.fromJson(Map<String, dynamic> json) =>
      _$DataAprovFromJson(json);
}
