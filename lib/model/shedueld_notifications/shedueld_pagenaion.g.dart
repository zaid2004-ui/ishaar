// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shedueld_pagenaion.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShedueldPagenaion _$ShedueldPagenaionFromJson(Map<String, dynamic> json) =>
    ShedueldPagenaion(
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
    );

Map<String, dynamic> _$ShedueldPagenaionToJson(ShedueldPagenaion instance) =>
    <String, dynamic>{
      'page': instance.page,
      'limit': instance.limit,
      'total': instance.total,
      'totalPages': instance.totalPages,
    };
