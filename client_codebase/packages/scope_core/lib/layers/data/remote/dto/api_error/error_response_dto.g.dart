// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ErrorResponseDto _$ErrorResponseDtoFromJson(Map<String, dynamic> json) =>
    _ErrorResponseDto(
      statusCode: (json['statusCode'] as num).toInt(),
      errorCode: json['errorCode'] as String,
      message: json['message'] as String,
      serverResetAtUtc: json['serverResetAtUtc'] == null
          ? null
          : DateTime.parse(json['serverResetAtUtc'] as String),
    );

Map<String, dynamic> _$ErrorResponseDtoToJson(_ErrorResponseDto instance) =>
    <String, dynamic>{
      'statusCode': instance.statusCode,
      'errorCode': instance.errorCode,
      'message': instance.message,
      'serverResetAtUtc': instance.serverResetAtUtc?.toIso8601String(),
    };
