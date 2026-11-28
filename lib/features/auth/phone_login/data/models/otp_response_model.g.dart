// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OtpResponseModel _$OtpResponseModelFromJson(Map<String, dynamic> json) =>
    OtpResponseModel(
      (json['otp'] as num?)?.toInt(),
      json['message'] as String?,
      json['hasError'] as bool,
    );

Map<String, dynamic> _$OtpResponseModelToJson(OtpResponseModel instance) =>
    <String, dynamic>{
      'message': instance.message,
      'otp': instance.otp,
      'hasError': instance.hasError,
    };
