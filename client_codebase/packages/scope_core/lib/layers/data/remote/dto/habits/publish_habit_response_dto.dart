import 'package:freezed_annotation/freezed_annotation.dart';

part 'publish_habit_response_dto.freezed.dart';
part 'publish_habit_response_dto.g.dart';

@freezed
abstract class PublishHabitResponseDto with _$PublishHabitResponseDto {
  const factory PublishHabitResponseDto({
    required String premadeHabitId,
  }) = _PublishHabitResponseDto;

  factory PublishHabitResponseDto.fromJson(Map<String, Object?> json) =>
      _$PublishHabitResponseDtoFromJson(json);
}
