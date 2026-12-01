import 'package:ishaar/model/shedueld_notifications/respons_data_sheduled_notification.dart';
import 'package:ishaar/model/shedueld_notifications/shedueld_pagenaion.dart';
import 'package:json_annotation/json_annotation.dart';
part 'respons_sheduled_notificaions.g.dart';

@JsonSerializable()
class ResponsSheduledNotificaions {
  final bool success;
  final List<ResponsDataSheduledNotification> data;
  final ShedueldPagenaion pagination;
  ResponsSheduledNotificaions({
    required this.success,
    required this.data,
    required this.pagination,
  });

  factory ResponsSheduledNotificaions.fromJson(Map<String, dynamic> json) {
    return _$ResponsSheduledNotificaionsFromJson(json);
  }
}
