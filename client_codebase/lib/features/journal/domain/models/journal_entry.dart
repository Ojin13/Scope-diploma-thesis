import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'journal_entry.freezed.dart';

@freezed
abstract class JournalEntry with _$JournalEntry implements BaseModel {
  factory JournalEntry({
    required String id,
    required String headline,
    required String content,
    required TimePeriod timePeriod,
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
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _JournalEntry;
  JournalEntry._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory JournalEntry.empty(String id) {
    return JournalEntry(
      id: id,
      headline: '',
      content: '',
      isDeleted: false,
      timePeriod: TimePeriod.empty(''),
    );
  }

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;

  bool get isAiAnalyzed => aiAnalyzedAtUtc != null;

  bool get hasAiStatChanges =>
      (gainedStrength ?? 0) != 0 ||
      (gainedIntelligence ?? 0) != 0 ||
      (gainedSocial ?? 0) != 0 ||
      (gainedVitality ?? 0) != 0 ||
      (gainedClarity ?? 0) != 0 ||
      (gainedCharisma ?? 0) != 0 ||
      (gainedWillpower ?? 0) != 0;
}
