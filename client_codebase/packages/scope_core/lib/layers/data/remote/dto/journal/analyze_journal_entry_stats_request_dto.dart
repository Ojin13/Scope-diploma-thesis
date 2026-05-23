import 'package:freezed_annotation/freezed_annotation.dart';

part 'analyze_journal_entry_stats_request_dto.freezed.dart';
part 'analyze_journal_entry_stats_request_dto.g.dart';

@freezed
abstract class AnalyzeJournalEntryStatsRequestDto
    with _$AnalyzeJournalEntryStatsRequestDto {
  const factory AnalyzeJournalEntryStatsRequestDto({
    required String headline,
    required String content,
  }) = _AnalyzeJournalEntryStatsRequestDto;

  factory AnalyzeJournalEntryStatsRequestDto.fromJson(
    Map<String, Object?> json,
  ) => _$AnalyzeJournalEntryStatsRequestDtoFromJson(json);
}
