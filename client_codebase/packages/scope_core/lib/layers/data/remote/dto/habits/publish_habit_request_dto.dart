import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';

part 'publish_habit_request_dto.freezed.dart';
part 'publish_habit_request_dto.g.dart';

@freezed
abstract class PublishHabitRequestDto with _$PublishHabitRequestDto {
  const factory PublishHabitRequestDto({
    required String habitName,
    required String description,
    required bool isBadHabit,
    required String iconCode,
    required HabitCategoryType categoryType,
    required PublishHabitUnitDataDto habitUnit,
    required PublishHabitIntervalDataDto habitInterval,
    int? statStrength,
    int? statIntelligence,
    int? statSocial,
    int? statVitality,
    int? statClarity,
    int? statCharisma,
    int? statWillpower,
  }) = _PublishHabitRequestDto;

  factory PublishHabitRequestDto.fromJson(Map<String, Object?> json) =>
      _$PublishHabitRequestDtoFromJson(json);
}

@freezed
abstract class PublishHabitUnitDataDto with _$PublishHabitUnitDataDto {
  const factory PublishHabitUnitDataDto({
    required String id,
    required String name,
    required UnitType unitType,
    required bool isGlobal,
  }) = _PublishHabitUnitDataDto;

  factory PublishHabitUnitDataDto.fromJson(Map<String, Object?> json) =>
      _$PublishHabitUnitDataDtoFromJson(json);
}

@freezed
abstract class PublishHabitIntervalDataDto with _$PublishHabitIntervalDataDto {
  const factory PublishHabitIntervalDataDto({
    required GoalIntervalType goalIntervalType,
    required ShowHabitIntervalType showHabitIntervalType,
    required String showHabitOnDays,
    required double completionGoal,
    required String habitUnitId,
    required String goalUnitId,
  }) = _PublishHabitIntervalDataDto;

  factory PublishHabitIntervalDataDto.fromJson(Map<String, Object?> json) =>
      _$PublishHabitIntervalDataDtoFromJson(json);
}
