// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journal_entry_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JournalEntryDto _$JournalEntryDtoFromJson(Map<String, dynamic> json) =>
    _JournalEntryDto(
      id: json['id'] as String,
      headline: json['headline'] as String,
      content: json['content'] as String,
      timePeriodId: json['timePeriodId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
      purpose:
          $enumDecodeNullable(_$JournalEntryPurposeEnumMap, json['purpose']) ??
          JournalEntryPurpose.normalWrite,
      guidedJournalQuestionSetId: json['guidedJournalQuestionSetId'] as String?,
      goalId: json['goalId'] as String?,
      gainedStrength: (json['gainedStrength'] as num?)?.toInt(),
      gainedIntelligence: (json['gainedIntelligence'] as num?)?.toInt(),
      gainedSocial: (json['gainedSocial'] as num?)?.toInt(),
      gainedVitality: (json['gainedVitality'] as num?)?.toInt(),
      gainedClarity: (json['gainedClarity'] as num?)?.toInt(),
      gainedCharisma: (json['gainedCharisma'] as num?)?.toInt(),
      gainedWillpower: (json['gainedWillpower'] as num?)?.toInt(),
      aiAnalyzedAtUtc: json['aiAnalyzedAtUtc'] == null
          ? null
          : DateTime.parse(json['aiAnalyzedAtUtc'] as String),
    );

Map<String, dynamic> _$JournalEntryDtoToJson(_JournalEntryDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'headline': instance.headline,
      'content': instance.content,
      'timePeriodId': instance.timePeriodId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'purpose': _$JournalEntryPurposeEnumMap[instance.purpose]!,
      'guidedJournalQuestionSetId': instance.guidedJournalQuestionSetId,
      'goalId': instance.goalId,
      'gainedStrength': instance.gainedStrength,
      'gainedIntelligence': instance.gainedIntelligence,
      'gainedSocial': instance.gainedSocial,
      'gainedVitality': instance.gainedVitality,
      'gainedClarity': instance.gainedClarity,
      'gainedCharisma': instance.gainedCharisma,
      'gainedWillpower': instance.gainedWillpower,
      'aiAnalyzedAtUtc': instance.aiAnalyzedAtUtc?.toIso8601String(),
    };

const _$JournalEntryPurposeEnumMap = {
  JournalEntryPurpose.normalWrite: 'normalWrite',
  JournalEntryPurpose.plan: 'plan',
  JournalEntryPurpose.retrospection: 'retrospection',
};
