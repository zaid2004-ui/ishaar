import 'package:json_annotation/json_annotation.dart';
part 'respons_data_sheduled_notification.g.dart';

@JsonSerializable()
class ResponsDataSheduledNotification {
  @JsonKey(name: '_id')
  final String id;
  final String title;
  final String status;
  final String messageType;
  final String scope;
  final int recipientCount;
  final bool isRecurring;
  final String? recurringPattern;
  final bool isEnabled;
  final DateTime scheduledAt;
  final DateTime? nextScheduledAt;

  new({
    required this.id,
    required this.title,
    required this.status,
    required this.messageType,
    required this.scope,
    required this.recipientCount,
    required this.isRecurring,
    required this.recurringPattern,
    required this.isEnabled,
    required this.scheduledAt,
    required this.nextScheduledAt,
  });

  factory ResponsDataSheduledNotification.fromJson(Map<String, dynamic> json) {
    return _$ResponsDataSheduledNotificationFromJson(json);
  }
}
