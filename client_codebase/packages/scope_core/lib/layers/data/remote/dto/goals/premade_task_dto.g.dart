// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_task_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PremadeTaskDto _$PremadeTaskDtoFromJson(Map<String, dynamic> json) =>
    _PremadeTaskDto(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      premadeGoalId: json['premadeGoalId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
      parentPremadeTaskId: json['parentPremadeTaskId'] as String?,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PremadeTaskDtoToJson(_PremadeTaskDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'premadeGoalId': instance.premadeGoalId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'parentPremadeTaskId': instance.parentPremadeTaskId,
      'sortOrder': instance.sortOrder,
    };
