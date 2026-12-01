// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'respons_sheduled_notificaions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponsSheduledNotificaions _$ResponsSheduledNotificaionsFromJson(
  Map<String, dynamic> json,
) => ResponsSheduledNotificaions(
  success: json['success'] as bool,
  data: (json['data'] as List<dynamic>)
      .map(
        (e) =>
            ResponsDataSheduledNotification.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  pagination: ShedueldPagenaion.fromJson(
    json['pagination'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$ResponsSheduledNotificaionsToJson(
  ResponsSheduledNotificaions instance,
) => <String, dynamic>{
  'success': instance.success,
  'data': instance.data,
  'pagination': instance.pagination,
};
