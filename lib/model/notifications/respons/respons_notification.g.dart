// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'respons_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponsNotification _$ResponsNotificationFromJson(Map<String, dynamic> json) =>
    ResponsNotification(
      success: json['success'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => DataNotification.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: Pagination.fromJson(
        json['pagination'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$ResponsNotificationToJson(
  ResponsNotification instance,
) => <String, dynamic>{
  'success': instance.success,
  'data': instance.data,
  'pagination': instance.pagination,
};
