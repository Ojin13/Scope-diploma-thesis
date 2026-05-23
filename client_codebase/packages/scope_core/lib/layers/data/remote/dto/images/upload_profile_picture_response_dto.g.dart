// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_profile_picture_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploadProfilePictureResponseDto _$UploadProfilePictureResponseDtoFromJson(
  Map<String, dynamic> json,
) => _UploadProfilePictureResponseDto(
  signedUrl: json['signedUrl'] as String,
  filename: json['filename'] as String,
  expiresAt: DateTime.parse(json['expiresAt'] as String),
  maxFileSizeBytes: (json['maxFileSizeBytes'] as num).toInt(),
);

Map<String, dynamic> _$UploadProfilePictureResponseDtoToJson(
  _UploadProfilePictureResponseDto instance,
) => <String, dynamic>{
  'signedUrl': instance.signedUrl,
  'filename': instance.filename,
  'expiresAt': instance.expiresAt.toIso8601String(),
  'maxFileSizeBytes': instance.maxFileSizeBytes,
};
