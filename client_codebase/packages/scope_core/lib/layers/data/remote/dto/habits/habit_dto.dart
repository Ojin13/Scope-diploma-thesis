import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';

part 'habit_dto.freezed.dart';
part 'habit_dto.g.dart';

@freezed
abstract class HabitDto with _$HabitDto {
  const factory HabitDto({
    required String id,
    required String name,
    required String description,
    required bool isBadHabit,
    required String unitId,
    required HabitCategoryType categoryType,
    required String iconCode,
    required DateTime startDate,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    required bool isPublished,
    String? premadeHabitId,
    DateTime? endDate,
    int? statStrength,
    int? statIntelligence,
    int? statSocial,
    int? statVitality,
    int? statClarity,
    int? statCharisma,
    int? statWillpower,
    int? reminderMinuteOfDay,
  }) = _HabitDto;

  factory HabitDto.fromJson(Map<String, Object?> json) =>
      _$HabitDtoFromJson(json);
}
