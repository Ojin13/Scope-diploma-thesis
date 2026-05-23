// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analyze_journal_entry_stats_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AnalyzeJournalEntryStatsRequestDto
_$AnalyzeJournalEntryStatsRequestDtoFromJson(Map<String, dynamic> json) =>
    _AnalyzeJournalEntryStatsRequestDto(
      headline: json['headline'] as String,
      content: json['content'] as String,
    );

Map<String, dynamic> _$AnalyzeJournalEntryStatsRequestDtoToJson(
  _AnalyzeJournalEntryStatsRequestDto instance,
) => <String, dynamic>{
  'headline': instance.headline,
  'content': instance.content,
};
