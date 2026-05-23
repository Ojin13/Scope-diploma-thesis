import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/journal/journal_entry_dto.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/services/current_user_service.dart';

class JournalEntryMapper {
  static Future<JournalEntry> toDomain(
    JournalEntriesTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain(decryptFunction);
  }

  static Future<JournalEntriesTableData> toEntity(
    JournalEntry domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(
      needsSync: needsSync,
      encryptFunction: encryptFunction,
    );
  }

  static Future<JournalEntry> fromDto(
    JournalEntryDto dto, {
    required Future<String> Function(String) decryptFunction,
  }) async {
    return dto.toDomain(decryptFunction: decryptFunction);
  }

  static Future<JournalEntryDto> toDto(
    JournalEntry domain, {
    required bool isDeleted,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toDto(encryptFunction: encryptFunction);
  }
}

extension JournalEntriesTableDataX on JournalEntriesTableData {
  Future<JournalEntry> toDomain(
    Future<String> Function(String) decryptFunction,
  ) async {
    return JournalEntry(
      id: id,
      headline: await decryptFunction(headline),
      content: await decryptFunction(content),
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      guidedJournalQuestionSetId: guidedJournalQuestionSetId,
      goalId: goalId,
      gainedStrength: gainedStrength,
      gainedIntelligence: gainedIntelligence,
      gainedSocial: gainedSocial,
      gainedVitality: gainedVitality,
      gainedClarity: gainedClarity,
      gainedCharisma: gainedCharisma,
      gainedWillpower: gainedWillpower,
      purpose: purpose,
      aiAnalyzedAtUtc: aiAnalyzedAtUtc,
      timePeriod: TimePeriod.empty(timePeriodId),
    );
  }
}

extension JournalEntryX on JournalEntry {
  Future<JournalEntriesTableData> toEntity({
    required Future<String> Function(String) encryptFunction,
    bool needsSync = true,
  }) async {
    return JournalEntriesTableData(
      id: id,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
      headline: await encryptFunction(headline),
      content: await encryptFunction(content),
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      timePeriodId: timePeriod.id,
      purpose: purpose,
      guidedJournalQuestionSetId: guidedJournalQuestionSetId,
      goalId: goalId,
      gainedStrength: gainedStrength,
      gainedIntelligence: gainedIntelligence,
      gainedSocial: gainedSocial,
      gainedVitality: gainedVitality,
      gainedClarity: gainedClarity,
      gainedCharisma: gainedCharisma,
      gainedWillpower: gainedWillpower,
      aiAnalyzedAtUtc: aiAnalyzedAtUtc,
    );
  }

  Future<JournalEntryDto> toDto({
    required Future<String> Function(String) encryptFunction,
  }) async {
    return JournalEntryDto(
      id: id,
      headline: await encryptFunction(headline),
      content: await encryptFunction(content),
      isDeleted: isDeleted,
      createdAt: createdAt.toUtc(),
      updatedAt: updatedAtUtc.toUtc(),
      timePeriodId: timePeriod.id,
      purpose: purpose,
      guidedJournalQuestionSetId: guidedJournalQuestionSetId,
      goalId: goalId,
      gainedStrength: gainedStrength,
      gainedIntelligence: gainedIntelligence,
      gainedSocial: gainedSocial,
      gainedVitality: gainedVitality,
      gainedClarity: gainedClarity,
      gainedCharisma: gainedCharisma,
      gainedWillpower: gainedWillpower,
      aiAnalyzedAtUtc: aiAnalyzedAtUtc?.toUtc(),
    );
  }
}

extension JournalEntryDtoX on JournalEntryDto {
  Future<JournalEntry> toDomain({
    required Future<String> Function(String) decryptFunction,
  }) async {
    return JournalEntry(
      id: id,
      headline: await decryptFunction(headline),
      content: await decryptFunction(content),
      createdAt: createdAt.toLocal(),
      updatedAtUtc: updatedAt.toUtc(),
      isDeleted: isDeleted,
      guidedJournalQuestionSetId: guidedJournalQuestionSetId,
      goalId: goalId,
      gainedStrength: gainedStrength,
      gainedIntelligence: gainedIntelligence,
      gainedSocial: gainedSocial,
      gainedVitality: gainedVitality,
      gainedClarity: gainedClarity,
      gainedCharisma: gainedCharisma,
      gainedWillpower: gainedWillpower,
      purpose: purpose,
      aiAnalyzedAtUtc: aiAnalyzedAtUtc?.toUtc(),
      timePeriod: TimePeriod.empty(timePeriodId),
    );
  }
}
