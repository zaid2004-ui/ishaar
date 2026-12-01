// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'respons_data_sheduled_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponsDataSheduledNotification _$ResponsDataSheduledNotificationFromJson(
  Map<String, dynamic> json,
) => ResponsDataSheduledNotification(
  id: json['_id'] as String,
  title: json['title'] as String,
  status: json['status'] as String,
  messageType: json['messageType'] as String,
  scope: json['scope'] as String,
  recipientCount: (json['recipientCount'] as num).toInt(),
  isRecurring: json['isRecurring'] as bool,
  recurringPattern: json['recurringPattern'] as String?,
  isEnabled: json['isEnabled'] as bool,
  scheduledAt: DateTime.parse(json['scheduledAt'] as String),
  nextScheduledAt: json['nextScheduledAt'] == null
      ? null
      : DateTime.parse(json['nextScheduledAt'] as String),
);

Map<String, dynamic> _$ResponsDataSheduledNotificationToJson(
  ResponsDataSheduledNotification instance,
) => <String, dynamic>{
  '_id': instance.id,
  'title': instance.title,
  'status': instance.status,
  'messageType': instance.messageType,
  'scope': instance.scope,
  'recipientCount': instance.recipientCount,
  'isRecurring': instance.isRecurring,
  'recurringPattern': instance.recurringPattern,
  'isEnabled': instance.isEnabled,
  'scheduledAt': instance.scheduledAt.toIso8601String(),
  'nextScheduledAt': instance.nextScheduledAt?.toIso8601String(),
};
