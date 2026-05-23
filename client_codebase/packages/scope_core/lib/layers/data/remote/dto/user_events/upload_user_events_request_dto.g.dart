// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_user_events_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploadUserEventsRequestDto _$UploadUserEventsRequestDtoFromJson(
  Map<String, dynamic> json,
) => _UploadUserEventsRequestDto(
  events: (json['events'] as List<dynamic>)
      .map((e) => UserEventDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$UploadUserEventsRequestDtoToJson(
  _UploadUserEventsRequestDto instance,
) => <String, dynamic>{'events': instance.events};
