import 'package:scope/features/habits/domain/models/habit_completion_projection.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_completion_projection_dto.dart';

class HabitCompletionProjectionMapper {
  static Future<HabitCompletionProjection> toDomain(
    HabitCompletionProjectionsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain(decryptFunction);
  }

  static Future<HabitCompletionProjectionsTableData> toEntity(
    HabitCompletionProjection domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(
      needsSync: needsSync,
      encryptFunction: encryptFunction,
    );
  }

  static HabitCompletionProjectionDto toDto(HabitCompletionProjection domain) {
    return HabitCompletionProjectionDto(
      id: domain.id,
      premadeHabitId: domain.premadeHabitId,
      projectionValue: domain.projectionValue,
      projectionDescription: domain.projectionDescription,
      timePeriod: domain.timePeriod,
      variant: domain.variant,
      unitId: domain.habitUnit.id,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
    );
  }

  static HabitCompletionProjection fromDto(HabitCompletionProjectionDto dto) {
    return HabitCompletionProjection(
      id: dto.id,
      premadeHabitId: dto.premadeHabitId,
      projectionValue: dto.projectionValue,
      projectionDescription: dto.projectionDescription,
      timePeriod: dto.timePeriod,
      variant: dto.variant,
      habitUnit: HabitUnit.empty(dto.unitId),
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }
}

extension HabitCompletionProjectionsTableDataX
    on HabitCompletionProjectionsTableData {
  Future<HabitCompletionProjection> toDomain(
    Future<String> Function(String) decryptFunction,
  ) async {
    return HabitCompletionProjection(
      id: id,
      projectionValue: projectionValue,
      projectionDescription: projectionDescription,
      timePeriod: timePeriod,
      variant: variant,
      habitUnit: HabitUnit.empty(unitId),
      premadeHabitId: premadeHabitId,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension HabitCompletionProjectionX on HabitCompletionProjection {
  Future<HabitCompletionProjectionsTableData> toEntity({
    required Future<String> Function(String) encryptFunction,
    bool needsSync = false,
  }) async {
    return HabitCompletionProjectionsTableData(
      id: id,
      projectionValue: projectionValue,
      projectionDescription: projectionDescription,
      timePeriod: timePeriod,
      variant: variant,
      unitId: habitUnit.id,
      premadeHabitId: premadeHabitId,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
    );
  }
}
