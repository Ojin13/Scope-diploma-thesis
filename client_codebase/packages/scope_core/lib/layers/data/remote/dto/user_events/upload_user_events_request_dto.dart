import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:scope_core/layers/data/remote/dto/user_events/user_event_dto.dart';

part 'upload_user_events_request_dto.freezed.dart';
part 'upload_user_events_request_dto.g.dart';

@freezed
abstract class UploadUserEventsRequestDto with _$UploadUserEventsRequestDto {
  const factory UploadUserEventsRequestDto({
    required List<UserEventDto> events,
  }) = _UploadUserEventsRequestDto;

  factory UploadUserEventsRequestDto.fromJson(Map<String, Object?> json) =>
      _$UploadUserEventsRequestDtoFromJson(json);
}
