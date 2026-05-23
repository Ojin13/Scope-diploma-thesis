// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_habit_banner_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploadHabitBannerResponseDto _$UploadHabitBannerResponseDtoFromJson(
  Map<String, dynamic> json,
) => _UploadHabitBannerResponseDto(
  signedUrl: json['signedUrl'] as String,
  filename: json['filename'] as String,
  expiresAt: DateTime.parse(json['expiresAt'] as String),
  maxFileSizeBytes: (json['maxFileSizeBytes'] as num).toInt(),
);

Map<String, dynamic> _$UploadHabitBannerResponseDtoToJson(
  _UploadHabitBannerResponseDto instance,
) => <String, dynamic>{
  'signedUrl': instance.signedUrl,
  'filename': instance.filename,
  'expiresAt': instance.expiresAt.toIso8601String(),
  'maxFileSizeBytes': instance.maxFileSizeBytes,
};
