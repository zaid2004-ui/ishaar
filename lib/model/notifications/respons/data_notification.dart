import 'package:json_annotation/json_annotation.dart';
part 'data_notification.g.dart';

@JsonSerializable()
class DataNotification {
  @JsonKey(name: '_id')
  final String id;
  final String title;
  final String messageType;
  final String status;
  final String scope;
  final int recipientCount;
  final String? serviceProviderName;
  final String? approvalStatus;
  final DateTime? sentAt;
  final DateTime? scheduledAt;
  final DateTime createdAt;

  DataNotification({
    required this.id,
    required this.title,
    required this.messageType,
    required this.status,
    required this.scope,
    required this.recipientCount,
    required this.serviceProviderName,
    required this.approvalStatus,
    required this.sentAt,
    required this.scheduledAt,
    required this.createdAt,
  });

  factory DataNotification.fromJson(Map<String, dynamic> json) =>
      _$DataNotificationFromJson(json);
}

//  "data": [
//     {
//       "_id": "6a2892c9569c90d57964f3c2",
//       "title": "5555",
//       "recipientCount": 0,
//       "messageType": "SMS",
//       "serviceProviderId": "696e0ad4f85e5ce63b61f1fc",
//       "serviceProviderName": "MobileAPI SMS Provider",
//       "isRecurring": true,
//       "recurringPattern": "monthly",
//       "scheduledAt": "2026-06-12T22:29:00.000Z",
//       "nextScheduledAt": null,
//       "isEnabled": false,
//       "status": "Pending",
//       "metadata": {
//         "templateId": "6a01a521eee20fd7824d632b",
//         "templateName": "BU confirm",
//         "audienceId": "6a01c16031f6591f4266dfd5",
//         "audienceName": "Customers1",
//         "createdBy": "11415",
//         "testNumber": null,
//         "isScheduled": true
//       },
//       "createdAt": "2026-06-09T22:25:13.039Z",
//       "updatedAt": "2026-06-12T22:29:53.146Z",
//       "scope": "notification"
//     },
