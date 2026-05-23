import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';

part 'habit_unit_dto.freezed.dart';
part 'habit_unit_dto.g.dart';

@freezed
abstract class HabitUnitDto with _$HabitUnitDto {
  const factory HabitUnitDto({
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
  }) = _HabitUnitDto;

  factory HabitUnitDto.fromJson(Map<String, Object?> json) =>
      _$HabitUnitDtoFromJson(json);
}
