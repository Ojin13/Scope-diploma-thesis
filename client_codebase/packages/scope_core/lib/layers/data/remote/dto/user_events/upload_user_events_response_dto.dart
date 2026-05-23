import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_user_events_response_dto.freezed.dart';
part 'upload_user_events_response_dto.g.dart';

@freezed
abstract class UploadUserEventsResponseDto with _$UploadUserEventsResponseDto {
  const factory UploadUserEventsResponseDto({
    required List<String> confirmedIds,
  }) = _UploadUserEventsResponseDto;

  factory UploadUserEventsResponseDto.fromJson(Map<String, Object?> json) =>
      _$UploadUserEventsResponseDtoFromJson(json);
}
