import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';

part 'habit_interval_dto.freezed.dart';
part 'habit_interval_dto.g.dart';

@freezed
abstract class HabitIntervalDto with _$HabitIntervalDto {
  const factory HabitIntervalDto({
    required String id,
    required GoalIntervalType goalIntervalType,
    required ShowHabitIntervalType showHabitIntervalType,
    required String showHabitOnDays,
    required DateTime startDate,
    required double completionGoal,
    required bool isGlobal,
    required String habitUnitId,
    required String goalUnitId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    String? habitId,
    DateTime? endDate,
    @Default(false) bool isTemplate,
  }) = _HabitIntervalDto;

  factory HabitIntervalDto.fromJson(Map<String, Object?> json) =>
      _$HabitIntervalDtoFromJson(json);
}
