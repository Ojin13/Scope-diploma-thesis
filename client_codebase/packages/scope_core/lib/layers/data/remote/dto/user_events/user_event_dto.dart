import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';

part 'user_event_dto.freezed.dart';
part 'user_event_dto.g.dart';

@freezed
abstract class UserEventDto with _$UserEventDto {
  const factory UserEventDto({
    required String id,
    required UserEventType eventType,
    required String eventData,
    required DateTime createdAt,
  }) = _UserEventDto;

  factory UserEventDto.fromJson(Map<String, Object?> json) =>
      _$UserEventDtoFromJson(json);
}
