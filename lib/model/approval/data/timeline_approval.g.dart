// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timeline_approval.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TimelineApproval _$TimelineApprovalFromJson(Map<String, dynamic> json) =>
    TimelineApproval(
      createdAt: DateTime.parse(json['createdAt'] as String),
      scheduledAt: json['scheduledAt'] == null
          ? null
          : DateTime.parse(json['scheduledAt'] as String),
    );

Map<String, dynamic> _$TimelineApprovalToJson(TimelineApproval instance) =>
    <String, dynamic>{
      'createdAt': instance.createdAt.toIso8601String(),
      'scheduledAt': instance.scheduledAt?.toIso8601String(),
    };
