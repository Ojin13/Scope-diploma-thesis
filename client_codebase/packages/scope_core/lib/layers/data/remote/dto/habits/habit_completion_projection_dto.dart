import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_completion_projections_table.dart';

part 'habit_completion_projection_dto.freezed.dart';
part 'habit_completion_projection_dto.g.dart';

@freezed
abstract class HabitCompletionProjectionDto
    with _$HabitCompletionProjectionDto {
  const factory HabitCompletionProjectionDto({
    required String id,
    required String premadeHabitId,
    required int projectionValue,
    required String projectionDescription,
    required ProjectionTimePeriod timePeriod,
    required ProjectionVariant variant,
    required String unitId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _HabitCompletionProjectionDto;

  factory HabitCompletionProjectionDto.fromJson(Map<String, Object?> json) =>
      _$HabitCompletionProjectionDtoFromJson(json);
}
