// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'respons_aprov.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponsAprov _$ResponsAprovFromJson(Map<String, dynamic> json) => ResponsAprov(
  success: json['success'] as bool,
  message: json['message'] as String,
  data: DataAprov.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ResponsAprovToJson(ResponsAprov instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };
