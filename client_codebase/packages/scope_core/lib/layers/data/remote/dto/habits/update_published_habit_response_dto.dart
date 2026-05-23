import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_published_habit_response_dto.freezed.dart';
part 'update_published_habit_response_dto.g.dart';

@freezed
abstract class UpdatePublishedHabitResponseDto
    with _$UpdatePublishedHabitResponseDto {
  const factory UpdatePublishedHabitResponseDto() =
      _UpdatePublishedHabitResponseDto;

  factory UpdatePublishedHabitResponseDto.fromJson(Map<String, Object?> json) =>
      _$UpdatePublishedHabitResponseDtoFromJson(json);
}
