import 'package:ishaar/model/approval/aprov/data_aprov.dart';
import 'package:json_annotation/json_annotation.dart';
part 'respons_aprov.g.dart';

@JsonSerializable()
class ResponsAprov {
  final bool success;
  final String message;
  final DataAprov data;
  ResponsAprov({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ResponsAprov.fromJson(Map<String, dynamic> json) =>
      _$ResponsAprovFromJson(json);
}
