// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_otp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseOtp _$ResponseOtpFromJson(Map<String, dynamic> json) => ResponseOtp(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  token: json['token'] as String?,
  refreshToken: json['refreshToken'] as String?,
);

Map<String, dynamic> _$ResponseOtpToJson(ResponseOtp instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'token': instance.token,
      'refreshToken': instance.refreshToken,
    };
