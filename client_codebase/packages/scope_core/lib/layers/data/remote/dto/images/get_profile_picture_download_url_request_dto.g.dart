// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_profile_picture_download_url_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GetProfilePictureDownloadUrlRequestDto
_$GetProfilePictureDownloadUrlRequestDtoFromJson(Map<String, dynamic> json) =>
    _GetProfilePictureDownloadUrlRequestDto(
      userId: json['userId'] as String,
      filename: json['filename'] as String,
    );

Map<String, dynamic> _$GetProfilePictureDownloadUrlRequestDtoToJson(
  _GetProfilePictureDownloadUrlRequestDto instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'filename': instance.filename,
};
