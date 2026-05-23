import 'dart:convert';

import 'package:scope/features/journal/domain/models/guided_journal_question_set.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/data/remote/dto/journal/guided_journal_question_set_dto.dart';

// questions list is stored as a json string in the table
class GuidedJournalQuestionSetMapper {
  static Future<GuidedJournalQuestionSet> toDomain(
    GuidedJournalQuestionSetsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<GuidedJournalQuestionSetsTableData> toEntity(
    GuidedJournalQuestionSet domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static GuidedJournalQuestionSet fromDto(GuidedJournalQuestionSetDto dto) {
    return GuidedJournalQuestionSet(
      id: dto.id,
      name: dto.name,
      description: dto.description,
      questions: dto.questions,
      imagePath: dto.imagePath,
      targetedTimePeriodTypes: _parseTimePeriodTypes(
        dto.targetedTimePeriodTypes,
      ),
      isForPlanning: dto.isForPlanning,
      isForReflection: dto.isForReflection,
      retrospectionCategory: dto.retrospectionCategory,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  static GuidedJournalQuestionSetDto toDto(GuidedJournalQuestionSet domain) {
    return GuidedJournalQuestionSetDto(
      id: domain.id,
      name: domain.name,
      description: domain.description,
      questions: domain.questions,
      imagePath: domain.imagePath,
      targetedTimePeriodTypes: domain.targetedTimePeriodTypes.isEmpty
          ? null
          : domain.targetedTimePeriodTypes.map((t) => t.name).toList(),
      isForPlanning: domain.isForPlanning,
      isForReflection: domain.isForReflection,
      retrospectionCategory: domain.retrospectionCategory,
      isDeleted: domain.isDeleted,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
    );
  }

  static List<TimePeriodType> _parseTimePeriodTypes(List<String>? raw) {
    if (raw == null || raw.isEmpty) {
      return const [];
    }
    return raw.map((name) => TimePeriodType.values.byName(name)).toList();
  }
}

extension GuidedJournalQuestionSetsTableDataX
    on GuidedJournalQuestionSetsTableData {
  GuidedJournalQuestionSet toDomain() {
    final questionsList = (jsonDecode(questions) as List<dynamic>)
        .cast<String>();
    final parsedTargetTypes = targetedTimePeriodTypes != null
        ? (jsonDecode(targetedTimePeriodTypes!) as List<dynamic>)
              .cast<String>()
              .map((name) => TimePeriodType.values.byName(name))
              .toList()
        : <TimePeriodType>[];
    return GuidedJournalQuestionSet(
      id: id,
      name: name,
      description: description,
      questions: questionsList,
      imagePath: imagePath,
      targetedTimePeriodTypes: parsedTargetTypes,
      isForPlanning: isForPlanning,
      isForReflection: isForReflection,
      retrospectionCategory: retrospectionCategory,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension GuidedJournalQuestionSetX on GuidedJournalQuestionSet {
  GuidedJournalQuestionSetsTableData toEntity({bool needsSync = true}) {
    return GuidedJournalQuestionSetsTableData(
      id: id,
      name: name,
      description: description,
      questions: jsonEncode(questions),
      imagePath: imagePath,
      targetedTimePeriodTypes: targetedTimePeriodTypes.isEmpty
          ? null
          : jsonEncode(targetedTimePeriodTypes.map((t) => t.name).toList()),
      isForPlanning: isForPlanning,
      isForReflection: isForReflection,
      retrospectionCategory: retrospectionCategory,
      isDeleted: isDeleted,
      needsSync: needsSync,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}
