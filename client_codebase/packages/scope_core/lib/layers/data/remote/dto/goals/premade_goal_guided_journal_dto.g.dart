// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_goal_guided_journal_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PremadeGoalGuidedJournalDto _$PremadeGoalGuidedJournalDtoFromJson(
  Map<String, dynamic> json,
) => _PremadeGoalGuidedJournalDto(
  id: json['id'] as String,
  premadeGoalId: json['premadeGoalId'] as String,
  guidedJournalQuestionSetId: json['guidedJournalQuestionSetId'] as String,
  isRequired: json['isRequired'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
);

Map<String, dynamic> _$PremadeGoalGuidedJournalDtoToJson(
  _PremadeGoalGuidedJournalDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'premadeGoalId': instance.premadeGoalId,
  'guidedJournalQuestionSetId': instance.guidedJournalQuestionSetId,
  'isRequired': instance.isRequired,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
};
