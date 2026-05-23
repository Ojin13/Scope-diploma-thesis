// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_profile_picture_download_url_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GetProfilePictureDownloadUrlResponseDto
_$GetProfilePictureDownloadUrlResponseDtoFromJson(Map<String, dynamic> json) =>
    _GetProfilePictureDownloadUrlResponseDto(
      signedUrl: json['signedUrl'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
    );

Map<String, dynamic> _$GetProfilePictureDownloadUrlResponseDtoToJson(
  _GetProfilePictureDownloadUrlResponseDto instance,
) => <String, dynamic>{
  'signedUrl': instance.signedUrl,
  'expiresAt': instance.expiresAt.toIso8601String(),
};
