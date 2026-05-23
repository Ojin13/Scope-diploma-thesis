// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_habit_banner_download_url_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GetHabitBannerDownloadUrlResponseDto
_$GetHabitBannerDownloadUrlResponseDtoFromJson(Map<String, dynamic> json) =>
    _GetHabitBannerDownloadUrlResponseDto(
      signedUrl: json['signedUrl'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
    );

Map<String, dynamic> _$GetHabitBannerDownloadUrlResponseDtoToJson(
  _GetHabitBannerDownloadUrlResponseDto instance,
) => <String, dynamic>{
  'signedUrl': instance.signedUrl,
  'expiresAt': instance.expiresAt.toIso8601String(),
};
