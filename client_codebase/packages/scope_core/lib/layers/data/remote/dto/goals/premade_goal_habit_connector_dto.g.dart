// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_goal_habit_connector_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PremadeGoalHabitConnectorDto _$PremadeGoalHabitConnectorDtoFromJson(
  Map<String, dynamic> json,
) => _PremadeGoalHabitConnectorDto(
  id: json['id'] as String,
  premadeGoalId: json['premadeGoalId'] as String,
  premadeHabitId: json['premadeHabitId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
);

Map<String, dynamic> _$PremadeGoalHabitConnectorDtoToJson(
  _PremadeGoalHabitConnectorDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'premadeGoalId': instance.premadeGoalId,
  'premadeHabitId': instance.premadeHabitId,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
};
