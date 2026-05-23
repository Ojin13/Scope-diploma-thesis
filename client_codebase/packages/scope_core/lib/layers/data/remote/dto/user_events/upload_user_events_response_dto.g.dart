// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_user_events_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploadUserEventsResponseDto _$UploadUserEventsResponseDtoFromJson(
  Map<String, dynamic> json,
) => _UploadUserEventsResponseDto(
  confirmedIds: (json['confirmedIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$UploadUserEventsResponseDtoToJson(
  _UploadUserEventsResponseDto instance,
) => <String, dynamic>{'confirmedIds': instance.confirmedIds};
