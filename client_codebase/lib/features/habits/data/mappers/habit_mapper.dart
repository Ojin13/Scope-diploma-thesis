import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class HabitMapper {
  static Future<Habit> toDomain(
    HabitsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain(decryptFunction);
  }

  static Future<HabitsTableData> toEntity(
    Habit domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(
      needsSync: needsSync,
      encryptFunction: encryptFunction,
    );
  }

  static Future<HabitDto> toDto(
    Habit domain, {
    required Future<String> Function(String) encryptFunction,
  }) async {
    // force UTC so the backend cannot misread a naive string
    return HabitDto(
      id: domain.id,
      name: await encryptFunction(domain.name),
      description: await encryptFunction(domain.description),
      isBadHabit: domain.isBadHabit,
      premadeHabitId: domain.premadeHabitId,
      isPublished: domain.isPublished,
      unitId: domain.habitUnit.id,
      categoryType: domain.categoryType,
      iconCode: domain.habitIcon.name,
      startDate: domain.startDate.toUtc(),
      endDate: domain.endDate?.toUtc(),
      statStrength: domain.statStrength,
      statIntelligence: domain.statIntelligence,
      statSocial: domain.statSocial,
      statVitality: domain.statVitality,
      statClarity: domain.statClarity,
      statCharisma: domain.statCharisma,
      statWillpower: domain.statWillpower,
      reminderMinuteOfDay: domain.reminderMinuteOfDay,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
    );
  }

  static Future<Habit> fromDto(
    HabitDto dto, {
    required Future<String> Function(String) decryptFunction,
  }) async {
    // user-facing dates go back to local wall-clock, updatedAtUtc stays UTC
    return Habit(
      id: dto.id,
      name: await decryptFunction(dto.name),
      description: await decryptFunction(dto.description),
      isBadHabit: dto.isBadHabit,
      premadeHabitId: dto.premadeHabitId,
      isPublished: dto.isPublished,
      habitUnit: HabitUnit.empty(dto.unitId),
      categoryType: dto.categoryType,
      habitIntervals: [],
      completionLogs: [],
      habitIcon: HabitIconService.getIconByCode(dto.iconCode),
      startDate: dto.startDate.toLocal(),
      endDate: dto.endDate?.toLocal(),
      statStrength: dto.statStrength,
      statIntelligence: dto.statIntelligence,
      statSocial: dto.statSocial,
      statVitality: dto.statVitality,
      statClarity: dto.statClarity,
      statCharisma: dto.statCharisma,
      statWillpower: dto.statWillpower,
      reminderMinuteOfDay: dto.reminderMinuteOfDay,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }
}

extension HabitsTableDataX on HabitsTableData {
  Future<Habit> toDomain(
    Future<String> Function(String) decryptFunction,
  ) async {
    return Habit(
      id: id,
      name: await decryptFunction(name),
      description: await decryptFunction(description),
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isBadHabit: isBadHabit,
      premadeHabitId: premadeHabitId,
      isPublished: isPublished,
      habitUnit: HabitUnit.empty(unitId),
      categoryType: categoryType,
      // repository hydrates these
      habitIntervals: [],
      completionLogs: [],
      habitIcon: HabitIconService.getIconByCode(iconCode),
      startDate: startDate,
      endDate: endDate,
      statStrength: statStrength,
      statIntelligence: statIntelligence,
      statSocial: statSocial,
      statVitality: statVitality,
      statClarity: statClarity,
      statCharisma: statCharisma,
      statWillpower: statWillpower,
      reminderMinuteOfDay: reminderMinuteOfDay,
      isDeleted: isDeleted,
    );
  }
}

extension HabitX on Habit {
  Future<HabitsTableData> toEntity({
    required Future<String> Function(String) encryptFunction,
    bool needsSync = true,
  }) async {
    return HabitsTableData(
      id: id,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
      name: await encryptFunction(name),
      description: await encryptFunction(description),
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
      isBadHabit: isBadHabit,
      premadeHabitId: premadeHabitId,
      isPublished: isPublished,
      unitId: habitUnit.id,
      categoryType: categoryType,
      iconCode: habitIcon.name,
      startDate: startDate,
      endDate: endDate,
      statStrength: statStrength,
      statIntelligence: statIntelligence,
      statSocial: statSocial,
      statVitality: statVitality,
      statClarity: statClarity,
      statCharisma: statCharisma,
      statWillpower: statWillpower,
      reminderMinuteOfDay: reminderMinuteOfDay,
    );
  }
}
