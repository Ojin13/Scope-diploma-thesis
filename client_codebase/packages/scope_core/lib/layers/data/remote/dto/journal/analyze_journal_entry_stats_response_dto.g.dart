// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analyze_journal_entry_stats_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AnalyzeJournalEntryStatsResponseDto
_$AnalyzeJournalEntryStatsResponseDtoFromJson(Map<String, dynamic> json) =>
    _AnalyzeJournalEntryStatsResponseDto(
      aiAnalyzedAtUtc: DateTime.parse(json['aiAnalyzedAtUtc'] as String),
      outcome: $enumDecode(
        _$JournalStatAnalysisOutcomeEnumMap,
        json['outcome'],
      ),
      totalNetChange: (json['totalNetChange'] as num).toInt(),
      gainedStrength: (json['gainedStrength'] as num?)?.toInt(),
      gainedIntelligence: (json['gainedIntelligence'] as num?)?.toInt(),
      gainedSocial: (json['gainedSocial'] as num?)?.toInt(),
      gainedVitality: (json['gainedVitality'] as num?)?.toInt(),
      gainedClarity: (json['gainedClarity'] as num?)?.toInt(),
      gainedCharisma: (json['gainedCharisma'] as num?)?.toInt(),
      gainedWillpower: (json['gainedWillpower'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AnalyzeJournalEntryStatsResponseDtoToJson(
  _AnalyzeJournalEntryStatsResponseDto instance,
) => <String, dynamic>{
  'aiAnalyzedAtUtc': instance.aiAnalyzedAtUtc.toIso8601String(),
  'outcome': _$JournalStatAnalysisOutcomeEnumMap[instance.outcome]!,
  'totalNetChange': instance.totalNetChange,
  'gainedStrength': instance.gainedStrength,
  'gainedIntelligence': instance.gainedIntelligence,
  'gainedSocial': instance.gainedSocial,
  'gainedVitality': instance.gainedVitality,
  'gainedClarity': instance.gainedClarity,
  'gainedCharisma': instance.gainedCharisma,
  'gainedWillpower': instance.gainedWillpower,
};

const _$JournalStatAnalysisOutcomeEnumMap = {
  JournalStatAnalysisOutcome.scored: 'scored',
  JournalStatAnalysisOutcome.noRelevantStatChanges: 'noRelevantStatChanges',
};
