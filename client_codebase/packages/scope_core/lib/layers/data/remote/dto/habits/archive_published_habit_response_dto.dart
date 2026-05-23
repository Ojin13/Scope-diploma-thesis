import 'package:freezed_annotation/freezed_annotation.dart';

part 'archive_published_habit_response_dto.freezed.dart';
part 'archive_published_habit_response_dto.g.dart';

@freezed
abstract class ArchivePublishedHabitResponseDto
    with _$ArchivePublishedHabitResponseDto {
  const factory ArchivePublishedHabitResponseDto() =
      _ArchivePublishedHabitResponseDto;

  factory ArchivePublishedHabitResponseDto.fromJson(
    Map<String, Object?> json,
  ) => _$ArchivePublishedHabitResponseDtoFromJson(json);
}
