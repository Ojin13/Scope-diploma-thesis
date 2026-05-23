// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskDto _$TaskDtoFromJson(Map<String, dynamic> json) => _TaskDto(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  isCompleted: json['isCompleted'] as bool,
  timePeriodId: json['timePeriodId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
  priority: $enumDecodeNullable(_$TaskPriorityTypeEnumMap, json['priority']),
  difficulty: (json['difficulty'] as num?)?.toInt(),
  parentTaskId: json['parentTaskId'] as String?,
  projectId: json['projectId'] as String?,
  premadeTaskId: json['premadeTaskId'] as String?,
  sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$TaskDtoToJson(_TaskDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'isCompleted': instance.isCompleted,
  'timePeriodId': instance.timePeriodId,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
  'priority': _$TaskPriorityTypeEnumMap[instance.priority],
  'difficulty': instance.difficulty,
  'parentTaskId': instance.parentTaskId,
  'projectId': instance.projectId,
  'premadeTaskId': instance.premadeTaskId,
  'sortOrder': instance.sortOrder,
};

const _$TaskPriorityTypeEnumMap = {
  TaskPriorityType.low: 'low',
  TaskPriorityType.normal: 'normal',
  TaskPriorityType.high: 'high',
  TaskPriorityType.critical: 'critical',
};
