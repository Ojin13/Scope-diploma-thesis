import 'package:freezed_annotation/freezed_annotation.dart';

part 'analyze_journal_entry_stats_response_dto.freezed.dart';
part 'analyze_journal_entry_stats_response_dto.g.dart';

enum JournalStatAnalysisOutcome {
  scored,
  noRelevantStatChanges,
}

@freezed
abstract class AnalyzeJournalEntryStatsResponseDto
    with _$AnalyzeJournalEntryStatsResponseDto {
  const factory AnalyzeJournalEntryStatsResponseDto({
    required DateTime aiAnalyzedAtUtc,
    required JournalStatAnalysisOutcome outcome,
    required int totalNetChange,
    int? gainedStrength,
    int? gainedIntelligence,
    int? gainedSocial,
    int? gainedVitality,
    int? gainedClarity,
    int? gainedCharisma,
    int? gainedWillpower,
  }) = _AnalyzeJournalEntryStatsResponseDto;

  factory AnalyzeJournalEntryStatsResponseDto.fromJson(
    Map<String, Object?> json,
  ) => _$AnalyzeJournalEntryStatsResponseDtoFromJson(json);
}
