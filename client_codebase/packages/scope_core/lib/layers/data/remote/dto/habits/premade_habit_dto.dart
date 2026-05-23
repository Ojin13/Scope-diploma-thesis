import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';

part 'premade_habit_dto.freezed.dart';
part 'premade_habit_dto.g.dart';

@freezed
abstract class PremadeHabitDto with _$PremadeHabitDto {
  const factory PremadeHabitDto({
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
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    @Default(false) bool isArchived,
    @Default(false) bool isGoalExclusive,
    String? bannerImageLocalPath,
    String? customBannerImageFilename,
    String? authorId,
    int? statStrength,
    int? statIntelligence,
    int? statSocial,
    int? statVitality,
    int? statClarity,
    int? statCharisma,
    int? statWillpower,
  }) = _PremadeHabitDto;

  factory PremadeHabitDto.fromJson(Map<String, Object?> json) =>
      _$PremadeHabitDtoFromJson(json);
}
