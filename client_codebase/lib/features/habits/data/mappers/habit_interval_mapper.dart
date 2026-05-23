import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_interval_dto.dart';

class HabitIntervalMapper {
  static Future<HabitInterval> toDomain(
    HabitIntervalsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<HabitIntervalsTableData> toEntity(
    HabitInterval domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static Future<HabitIntervalDto> toDto(
    HabitInterval domain, {
    required Future<String> Function(String) encryptFunction,
  }) async {
    // force UTC so the backend does not misread a naive string
    return HabitIntervalDto(
      id: domain.id,
      habitId: domain.habitId,
      goalIntervalType: domain.goalIntervalType,
      showHabitIntervalType: domain.showHabitIntervalType,
      showHabitOnDays: domain.showHabitOnDays,
      startDate: domain.startDate.toUtc(),
      endDate: domain.endDate?.toUtc(),
      completionGoal: domain.completionGoal,
      isGlobal: domain.isGlobal,
      habitUnitId: domain.habitUnitId,
      goalUnitId: domain.goalUnitId,
      isTemplate: domain.isTemplate,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
    );
  }

  static HabitInterval fromDto(HabitIntervalDto dto) {
    // user-facing dates go back to local wall-clock, updatedAtUtc stays UTC
    return HabitInterval(
      id: dto.id,
      habitId: dto.habitId,
      goalIntervalType: dto.goalIntervalType,
      showHabitIntervalType: dto.showHabitIntervalType,
      showHabitOnDays: dto.showHabitOnDays,
      startDate: dto.startDate.toLocal(),
      endDate: dto.endDate?.toLocal(),
      completionGoal: dto.completionGoal,
      isGlobal: dto.isGlobal,
      habitUnitId: dto.habitUnitId,
      goalUnitId: dto.goalUnitId,
      isTemplate: dto.isTemplate,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }
}

extension HabitIntervalsTableDataX on HabitIntervalsTableData {
  HabitInterval toDomain() {
    return HabitInterval(
      id: id,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      goalIntervalType: goalIntervalType,
      showHabitIntervalType: showHabitIntervalType,
      showHabitOnDays: showHabitOnDays,
      startDate: startDate,
      completionGoal: completionGoal,
      habitUnitId: habitUnitId,
      habitId: habitId,
      isGlobal: isGlobal,
      isDeleted: isDeleted,
      endDate: endDate,
      goalUnitId: goalUnitId,
      isTemplate: isTemplate,
    );
  }
}

extension HabitIntervalX on HabitInterval {
  HabitIntervalsTableData toEntity({bool needsSync = true}) {
    return HabitIntervalsTableData(
      id: id,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      needsSync: needsSync,
      isDeleted: isDeleted,
      goalIntervalType: goalIntervalType,
      showHabitIntervalType: showHabitIntervalType,
      showHabitOnDays: showHabitOnDays,
      startDate: startDate,
      endDate: endDate,
      completionGoal: completionGoal,
      isGlobal: isGlobal,
      habitUnitId: habitUnitId,
      habitId: habitId,
      goalUnitId: goalUnitId,
      isTemplate: isTemplate,
    );
  }
}
