import 'package:json_annotation/json_annotation.dart';
part 'message.g.dart';

@JsonSerializable()
class Message {
  final String raw;

  Message({required this.raw});
  factory Message.fromJson(Map<String, dynamic> json) =>
      _$MessageFromJson(json);
}
