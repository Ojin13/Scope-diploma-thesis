import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';

part 'update_published_habit_request_dto.freezed.dart';
part 'update_published_habit_request_dto.g.dart';

// Unit cannot be changed after publishing.
@freezed
abstract class UpdatePublishedHabitRequestDto
    with _$UpdatePublishedHabitRequestDto {
  const factory UpdatePublishedHabitRequestDto({
    required String premadeHabitId,
    required String habitName,
    required String description,
    required bool isBadHabit,
    required String iconCode,
    required HabitCategoryType categoryType,
    required UpdatePublishedHabitIntervalDataDto habitInterval,
    int? statStrength,
    int? statIntelligence,
    int? statSocial,
    int? statVitality,
    int? statClarity,
    int? statCharisma,
    int? statWillpower,
  }) = _UpdatePublishedHabitRequestDto;

  factory UpdatePublishedHabitRequestDto.fromJson(Map<String, Object?> json) =>
      _$UpdatePublishedHabitRequestDtoFromJson(json);
}

@freezed
abstract class UpdatePublishedHabitIntervalDataDto
    with _$UpdatePublishedHabitIntervalDataDto {
  const factory UpdatePublishedHabitIntervalDataDto({
    required GoalIntervalType goalIntervalType,
    required ShowHabitIntervalType showHabitIntervalType,
    required String showHabitOnDays,
    required double completionGoal,
  }) = _UpdatePublishedHabitIntervalDataDto;

  factory UpdatePublishedHabitIntervalDataDto.fromJson(
    Map<String, Object?> json,
  ) => _$UpdatePublishedHabitIntervalDataDtoFromJson(json);
}
