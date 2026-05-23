import 'package:scope/features/goals/domain/models/premade_goal_guided_journal.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/goals/premade_goal_guided_journal_dto.dart';

class PremadeGoalGuidedJournalMapper {
  static Future<PremadeGoalGuidedJournal> toDomain(
    PremadeGoalGuidedJournalsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<PremadeGoalGuidedJournalsTableData> toEntity(
    PremadeGoalGuidedJournal domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static PremadeGoalGuidedJournal fromDto(PremadeGoalGuidedJournalDto dto) {
    return PremadeGoalGuidedJournal(
      id: dto.id,
      premadeGoalId: dto.premadeGoalId,
      guidedJournalQuestionSetId: dto.guidedJournalQuestionSetId,

      isRequired: dto.isRequired,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  static PremadeGoalGuidedJournalDto toDto(PremadeGoalGuidedJournal domain) {
    return PremadeGoalGuidedJournalDto(
      id: domain.id,
      premadeGoalId: domain.premadeGoalId,
      guidedJournalQuestionSetId: domain.guidedJournalQuestionSetId,

      isRequired: domain.isRequired,
      isDeleted: domain.isDeleted,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
    );
  }
}

extension PremadeGoalGuidedJournalsTableDataX
    on PremadeGoalGuidedJournalsTableData {
  PremadeGoalGuidedJournal toDomain() {
    return PremadeGoalGuidedJournal(
      id: id,
      premadeGoalId: premadeGoalId,
      guidedJournalQuestionSetId: guidedJournalQuestionSetId,

      isRequired: isRequired,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension PremadeGoalGuidedJournalX on PremadeGoalGuidedJournal {
  PremadeGoalGuidedJournalsTableData toEntity({bool needsSync = true}) {
    return PremadeGoalGuidedJournalsTableData(
      id: id,
      premadeGoalId: premadeGoalId,
      guidedJournalQuestionSetId: guidedJournalQuestionSetId,

      isRequired: isRequired,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
