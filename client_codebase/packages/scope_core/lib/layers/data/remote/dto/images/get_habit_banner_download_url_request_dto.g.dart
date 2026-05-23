// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_habit_banner_download_url_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GetHabitBannerDownloadUrlRequestDto
_$GetHabitBannerDownloadUrlRequestDtoFromJson(Map<String, dynamic> json) =>
    _GetHabitBannerDownloadUrlRequestDto(
      habitId: json['habitId'] as String,
      filename: json['filename'] as String,
    );

Map<String, dynamic> _$GetHabitBannerDownloadUrlRequestDtoToJson(
  _GetHabitBannerDownloadUrlRequestDto instance,
) => <String, dynamic>{
  'habitId': instance.habitId,
  'filename': instance.filename,
};
