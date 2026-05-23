import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';

part 'get_all_custom_premade_habits_response_dto.freezed.dart';
part 'get_all_custom_premade_habits_response_dto.g.dart';

@freezed
abstract class GetAllCustomPremadeHabitsResponseDto
    with _$GetAllCustomPremadeHabitsResponseDto {
  const factory GetAllCustomPremadeHabitsResponseDto({
    required List<CustomPremadeHabitDto> habits,
  }) = _GetAllCustomPremadeHabitsResponseDto;

  factory GetAllCustomPremadeHabitsResponseDto.fromJson(
    Map<String, Object?> json,
  ) => _$GetAllCustomPremadeHabitsResponseDtoFromJson(json);
}

@freezed
abstract class CustomPremadeHabitDto with _$CustomPremadeHabitDto {
  const factory CustomPremadeHabitDto({
    required String id,
    required String name,
    required String description,
    required bool isBadHabit,
    required UnitType acceptedUnitType,
    required String unitId,
    required String intervalId,
    required HabitCategoryType categoryType,
    required String iconCode,
    required int numberOfUsers,
    required String authorId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    required CustomPremadeHabitUnitDto unit,
    required CustomPremadeHabitIntervalDto interval,
    String? customBannerImageFilename,
    int? statStrength,
    int? statIntelligence,
    int? statSocial,
    int? statVitality,
    int? statClarity,
    int? statCharisma,
    int? statWillpower,
  }) = _CustomPremadeHabitDto;

  factory CustomPremadeHabitDto.fromJson(Map<String, Object?> json) =>
      _$CustomPremadeHabitDtoFromJson(json);
}

@freezed
abstract class CustomPremadeHabitUnitDto with _$CustomPremadeHabitUnitDto {
  const factory CustomPremadeHabitUnitDto({
    required String id,
    required String name,
    required UnitType unitType,
    required bool isGlobal,
    required bool isArchived,
    required bool isTemplate,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    @Default(false) bool isClonedFromPremade,
  }) = _CustomPremadeHabitUnitDto;

  factory CustomPremadeHabitUnitDto.fromJson(Map<String, Object?> json) =>
      _$CustomPremadeHabitUnitDtoFromJson(json);
}

@freezed
abstract class CustomPremadeHabitIntervalDto
    with _$CustomPremadeHabitIntervalDto {
  const factory CustomPremadeHabitIntervalDto({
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
  }) = _CustomPremadeHabitIntervalDto;

  factory CustomPremadeHabitIntervalDto.fromJson(Map<String, Object?> json) =>
      _$CustomPremadeHabitIntervalDtoFromJson(json);
}
