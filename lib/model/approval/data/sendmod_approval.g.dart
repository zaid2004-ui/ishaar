// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sendmod_approval.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendmodApproval _$SendmodApprovalFromJson(Map<String, dynamic> json) =>
    SendmodApproval(
      type: json['type'] as String,
      isRecurring: json['isRecurring'] as bool,
      recurringPattern: json['recurringPattern'] as String?,
    );

Map<String, dynamic> _$SendmodApprovalToJson(SendmodApproval instance) =>
    <String, dynamic>{
      'type': instance.type,
      'isRecurring': instance.isRecurring,
      'recurringPattern': instance.recurringPattern,
    };
