// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_habit_connector_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GoalHabitConnectorDto _$GoalHabitConnectorDtoFromJson(
  Map<String, dynamic> json,
) => _GoalHabitConnectorDto(
  id: json['id'] as String,
  goalId: json['goalId'] as String,
  habitId: json['habitId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
);

Map<String, dynamic> _$GoalHabitConnectorDtoToJson(
  _GoalHabitConnectorDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'goalId': instance.goalId,
  'habitId': instance.habitId,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
};
