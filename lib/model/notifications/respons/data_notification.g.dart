// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DataNotification _$DataNotificationFromJson(Map<String, dynamic> json) =>
    DataNotification(
      id: json['_id'] as String,
      title: json['title'] as String,
      messageType: json['messageType'] as String,
      status: json['status'] as String,
      scope: json['scope'] as String,
      recipientCount: (json['recipientCount'] as num).toInt(),
      serviceProviderName: json['serviceProviderName'] as String?,
      approvalStatus: json['approvalStatus'] as String?,
      sentAt: json['sentAt'] == null
          ? null
          : DateTime.parse(json['sentAt'] as String),
      scheduledAt: json['scheduledAt'] == null
          ? null
          : DateTime.parse(json['scheduledAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$DataNotificationToJson(DataNotification instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'title': instance.title,
      'messageType': instance.messageType,
      'status': instance.status,
      'scope': instance.scope,
      'recipientCount': instance.recipientCount,
      'serviceProviderName': instance.serviceProviderName,
      'approvalStatus': instance.approvalStatus,
      'sentAt': instance.sentAt?.toIso8601String(),
      'scheduledAt': instance.scheduledAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
    };
