import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';

part 'journal_entry_dto.freezed.dart';
part 'journal_entry_dto.g.dart';

@freezed
abstract class JournalEntryDto with _$JournalEntryDto {
  const factory JournalEntryDto({
    required String id,
    required String headline,
    required String content,
    required String timePeriodId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    @Default(JournalEntryPurpose.normalWrite) JournalEntryPurpose purpose,
    String? guidedJournalQuestionSetId,
    String? goalId,
    int? gainedStrength,
    int? gainedIntelligence,
    int? gainedSocial,
    int? gainedVitality,
    int? gainedClarity,
    int? gainedCharisma,
    int? gainedWillpower,
    DateTime? aiAnalyzedAtUtc,
  }) = _JournalEntryDto;

  factory JournalEntryDto.fromJson(Map<String, Object?> json) =>
      _$JournalEntryDtoFromJson(json);
}
