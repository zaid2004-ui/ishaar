// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'respons_data_approval.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponsDataApproval _$ResponsDataApprovalFromJson(
  Map<String, dynamic> json,
) => ResponsDataApproval(
  id: json['id'] as String,
  title: json['title'] as String,
  scope: json['scope'] as String,
  channel: json['channel'] as String,
  canTakeAction: json['canTakeAction'] as bool,
  provider: ProviderApproval.fromJson(json['provider'] as Map<String, dynamic>),
  timeline: TimelineApproval.fromJson(json['timeline'] as Map<String, dynamic>),
  testMode: TestmodeApproval.fromJson(json['testMode'] as Map<String, dynamic>),
  sendMode: SendmodApproval.fromJson(json['sendMode'] as Map<String, dynamic>),
  status: ProviderStatus.fromJson(json['status'] as Map<String, dynamic>),
  audience: AudienceApproval.fromJson(json['audience'] as Map<String, dynamic>),
  template: TemplateApproval.fromJson(json['template'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ResponsDataApprovalToJson(
  ResponsDataApproval instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'scope': instance.scope,
  'channel': instance.channel,
  'canTakeAction': instance.canTakeAction,
  'provider': instance.provider,
  'timeline': instance.timeline,
  'testMode': instance.testMode,
  'sendMode': instance.sendMode,
  'status': instance.status,
  'audience': instance.audience,
  'template': instance.template,
};
