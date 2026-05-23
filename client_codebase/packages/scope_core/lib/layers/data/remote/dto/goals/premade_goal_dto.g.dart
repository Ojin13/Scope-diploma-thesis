// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_goal_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PremadeGoalDto _$PremadeGoalDtoFromJson(
  Map<String, dynamic> json,
) => _PremadeGoalDto(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  difficulty: (json['difficulty'] as num).toInt(),
  categoryType: $enumDecode(_$GoalCategoryTypeEnumMap, json['categoryType']),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
  timePeriodType:
      $enumDecodeNullable(_$TimePeriodTypeEnumMap, json['timePeriodType']) ??
      TimePeriodType.month,
  allowUnorderedCompletion: json['allowUnorderedCompletion'] as bool? ?? false,
  numberOfUsers: (json['numberOfUsers'] as num?)?.toInt() ?? 0,
  bannerFilename: json['bannerFilename'] as String?,
  imagePath: json['imagePath'] as String?,
  parentPremadeGoalId: json['parentPremadeGoalId'] as String?,
  isContainer: json['isContainer'] as bool? ?? false,
  timePeriodOffset: (json['timePeriodOffset'] as num?)?.toInt() ?? 0,
  sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
  premadeDungeonId: json['premadeDungeonId'] as String?,
);

Map<String, dynamic> _$PremadeGoalDtoToJson(_PremadeGoalDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'difficulty': instance.difficulty,
      'categoryType': _$GoalCategoryTypeEnumMap[instance.categoryType]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'timePeriodType': _$TimePeriodTypeEnumMap[instance.timePeriodType]!,
      'allowUnorderedCompletion': instance.allowUnorderedCompletion,
      'numberOfUsers': instance.numberOfUsers,
      'bannerFilename': instance.bannerFilename,
      'imagePath': instance.imagePath,
      'parentPremadeGoalId': instance.parentPremadeGoalId,
      'isContainer': instance.isContainer,
      'timePeriodOffset': instance.timePeriodOffset,
      'sortOrder': instance.sortOrder,
      'premadeDungeonId': instance.premadeDungeonId,
    };

const _$GoalCategoryTypeEnumMap = {
  GoalCategoryType.fitness: 'fitness',
  GoalCategoryType.social: 'social',
  GoalCategoryType.mindfulness: 'mindfulness',
  GoalCategoryType.learning: 'learning',
  GoalCategoryType.finance: 'finance',
  GoalCategoryType.work: 'work',
  GoalCategoryType.nutrition: 'nutrition',
  GoalCategoryType.health: 'health',
};

const _$TimePeriodTypeEnumMap = {
  TimePeriodType.day: 'day',
  TimePeriodType.week: 'week',
  TimePeriodType.month: 'month',
  TimePeriodType.year: 'year',
};
