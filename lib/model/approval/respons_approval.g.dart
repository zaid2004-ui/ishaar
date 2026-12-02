// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'respons_approval.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponsApproval _$ResponsApprovalFromJson(Map<String, dynamic> json) =>
    ResponsApproval(
      success: json['success'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => ResponsDataApproval.fromJson(e as Map<String, dynamic>))
          .toList(),
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$ResponsApprovalToJson(ResponsApproval instance) =>
    <String, dynamic>{
      'success': instance.success,
      'data': instance.data,
      'count': instance.count,
    };
