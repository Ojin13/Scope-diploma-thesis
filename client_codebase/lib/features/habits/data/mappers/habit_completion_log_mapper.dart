import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_completion_log_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class HabitCompletionLogMapper {
  static Future<HabitCompletionLog> toDomain(
    HabitCompletionLogsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain(decryptFunction);
  }

  static Future<HabitCompletionLogsTableData> toEntity(
    HabitCompletionLog domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(
      needsSync: needsSync,
      encryptFunction: encryptFunction,
    );
  }

  static Future<HabitCompletionLogDto> toDto(
    HabitCompletionLog domain, {
    required Future<String> Function(String) encryptFunction,
  }) async {
    // force UTC so the backend cannot misread a naive string
    return HabitCompletionLogDto(
      id: domain.id,
      habitId: domain.habitId,
      unitId: domain.unitId,
      intervalId: domain.intervalId,
      logTime: domain.logTime.toUtc(),
      logValue: domain.logValue,
      logNote: domain.logNote == null
          ? null
          : await encryptFunction(domain.logNote!),
      gainedExperience: domain.gainedExperience,
      gainedStrength: domain.gainedStrength,
      gainedIntelligence: domain.gainedIntelligence,
      gainedSocial: domain.gainedSocial,
      gainedVitality: domain.gainedVitality,
      gainedClarity: domain.gainedClarity,
      gainedCharisma: domain.gainedCharisma,
      gainedWillpower: domain.gainedWillpower,
      logPrice: domain.logPrice,
      wonTimerBattle: domain.wonTimerBattle,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
    );
  }

  static Future<HabitCompletionLog> fromDto(
    HabitCompletionLogDto dto, {
    required Future<String> Function(String) decryptFunction,
  }) async {
    // user-facing timestamps go back to local wall-clock, updatedAtUtc stays UTC
    return HabitCompletionLog(
      id: dto.id,
      habitId: dto.habitId,
      unitId: dto.unitId,
      intervalId: dto.intervalId,
      logTime: dto.logTime.toLocal(),
      logValue: dto.logValue,
      logNote: dto.logNote == null ? null : await decryptFunction(dto.logNote!),
      gainedExperience: dto.gainedExperience,
      gainedStrength: dto.gainedStrength,
      gainedIntelligence: dto.gainedIntelligence,
      gainedSocial: dto.gainedSocial,
      gainedVitality: dto.gainedVitality,
      gainedClarity: dto.gainedClarity,
      gainedCharisma: dto.gainedCharisma,
      gainedWillpower: dto.gainedWillpower,
      logPrice: dto.logPrice,
      wonTimerBattle: dto.wonTimerBattle,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }
}

extension HabitCompletionLogsTableDataX on HabitCompletionLogsTableData {
  Future<HabitCompletionLog> toDomain(
    Future<String> Function(String) decryptFunction,
  ) async {
    return HabitCompletionLog(
      id: id,
      habitId: habitId,
      unitId: unitId,
      intervalId: intervalId,
      logNote: logNote == null ? null : await decryptFunction(logNote!),
      logValue: logValue,
      gainedExperience: gainedExperience,
      gainedStrength: gainedStrength,
      gainedIntelligence: gainedIntelligence,
      gainedSocial: gainedSocial,
      gainedVitality: gainedVitality,
      gainedClarity: gainedClarity,
      gainedCharisma: gainedCharisma,
      gainedWillpower: gainedWillpower,
      logPrice: logPrice,
      wonTimerBattle: wonTimerBattle,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      logTime: logTime,
    );
  }
}

extension HabitCompletionLogX on HabitCompletionLog {
  Future<HabitCompletionLogsTableData> toEntity({
    required Future<String> Function(String) encryptFunction,
    bool needsSync = true,
  }) async {
    return HabitCompletionLogsTableData(
      id: id,
      habitId: habitId,
      unitId: unitId,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
      intervalId: intervalId,
      logNote: logNote == null ? null : await encryptFunction(logNote!),
      logValue: logValue,
      gainedExperience: gainedExperience,
      gainedStrength: gainedStrength,
      gainedIntelligence: gainedIntelligence,
      gainedSocial: gainedSocial,
      gainedVitality: gainedVitality,
      gainedClarity: gainedClarity,
      gainedCharisma: gainedCharisma,
      gainedWillpower: gainedWillpower,
      logPrice: logPrice,
      wonTimerBattle: wonTimerBattle,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      logTime: logTime,
      isDeleted: isDeleted,
      needsSync: needsSync,
    );
  }
}
