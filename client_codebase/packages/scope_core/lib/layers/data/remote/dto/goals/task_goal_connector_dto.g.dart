// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_goal_connector_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskGoalConnectorDto _$TaskGoalConnectorDtoFromJson(
  Map<String, dynamic> json,
) => _TaskGoalConnectorDto(
  id: json['id'] as String,
  goalId: json['goalId'] as String,
  taskId: json['taskId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
);

Map<String, dynamic> _$TaskGoalConnectorDtoToJson(
  _TaskGoalConnectorDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'goalId': instance.goalId,
  'taskId': instance.taskId,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
};
