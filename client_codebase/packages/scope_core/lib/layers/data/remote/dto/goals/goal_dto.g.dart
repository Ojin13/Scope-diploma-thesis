// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GoalDto _$GoalDtoFromJson(Map<String, dynamic> json) => _GoalDto(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  timePeriodId: json['timePeriodId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
  isCompleted: json['isCompleted'] as bool,
  started: DateTime.parse(json['started'] as String),
  categoryType: $enumDecodeNullable(
    _$GoalCategoryTypeEnumMap,
    json['categoryType'],
  ),
  deadline: json['deadline'] == null
      ? null
      : DateTime.parse(json['deadline'] as String),
  parentGoalId: json['parentGoalId'] as String?,
  premadeGoalId: json['premadeGoalId'] as String?,
  imagePath: json['imagePath'] as String?,
  motivation: json['motivation'] as String?,
  desiredOutcome: json['desiredOutcome'] as String?,
  weeklyRetrospectionEnabled:
      json['weeklyRetrospectionEnabled'] as bool? ?? false,
  monthlyRetrospectionEnabled:
      json['monthlyRetrospectionEnabled'] as bool? ?? false,
  reflectionReminderMinuteOfDay: (json['reflectionReminderMinuteOfDay'] as num?)
      ?.toInt(),
  allowUnorderedCompletion: json['allowUnorderedCompletion'] as bool? ?? false,
  isContainer: json['isContainer'] as bool? ?? false,
  isRootParent: json['isRootParent'] as bool? ?? false,
  sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
  premadeDungeonId: json['premadeDungeonId'] as String?,
);

Map<String, dynamic> _$GoalDtoToJson(_GoalDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'timePeriodId': instance.timePeriodId,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
  'isCompleted': instance.isCompleted,
  'started': instance.started.toIso8601String(),
  'categoryType': _$GoalCategoryTypeEnumMap[instance.categoryType],
  'deadline': instance.deadline?.toIso8601String(),
  'parentGoalId': instance.parentGoalId,
  'premadeGoalId': instance.premadeGoalId,
  'imagePath': instance.imagePath,
  'motivation': instance.motivation,
  'desiredOutcome': instance.desiredOutcome,
  'weeklyRetrospectionEnabled': instance.weeklyRetrospectionEnabled,
  'monthlyRetrospectionEnabled': instance.monthlyRetrospectionEnabled,
  'reflectionReminderMinuteOfDay': instance.reflectionReminderMinuteOfDay,
  'allowUnorderedCompletion': instance.allowUnorderedCompletion,
  'isContainer': instance.isContainer,
  'isRootParent': instance.isRootParent,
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
