import 'package:ishaar/model/notifications/respons/data_notification.dart';
import 'package:ishaar/model/notifications/respons/pagination.dart';
import 'package:json_annotation/json_annotation.dart';
part 'respons_notification.g.dart';

@JsonSerializable()
class ResponsNotification {
  final bool success;
  final List<DataNotification> data;
  final Pagination pagination;

  ResponsNotification({
    required this.success,
    required this.data,
    required this.pagination,
  });

  factory ResponsNotification.fromJson(Map<String, dynamic> json) =>
      _$ResponsNotificationFromJson(json);
}
