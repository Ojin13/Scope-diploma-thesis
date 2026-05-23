// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guided_journal_question_set_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GuidedJournalQuestionSetDto _$GuidedJournalQuestionSetDtoFromJson(
  Map<String, dynamic> json,
) => _GuidedJournalQuestionSetDto(
  id: json['id'] as String,
  name: json['name'] as String,
  questions: (json['questions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
  description: json['description'] as String?,
  imagePath: json['imagePath'] as String?,
  targetedTimePeriodTypes: (json['targetedTimePeriodTypes'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  isForPlanning: json['isForPlanning'] as bool? ?? false,
  isForReflection: json['isForReflection'] as bool? ?? false,
  retrospectionCategory: $enumDecodeNullable(
    _$RetrospectionCategoryEnumMap,
    json['retrospectionCategory'],
  ),
);

Map<String, dynamic> _$GuidedJournalQuestionSetDtoToJson(
  _GuidedJournalQuestionSetDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'questions': instance.questions,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
  'description': instance.description,
  'imagePath': instance.imagePath,
  'targetedTimePeriodTypes': instance.targetedTimePeriodTypes,
  'isForPlanning': instance.isForPlanning,
  'isForReflection': instance.isForReflection,
  'retrospectionCategory':
      _$RetrospectionCategoryEnumMap[instance.retrospectionCategory],
};

const _$RetrospectionCategoryEnumMap = {
  RetrospectionCategory.general: 'general',
  RetrospectionCategory.goalProgress: 'goalProgress',
};
