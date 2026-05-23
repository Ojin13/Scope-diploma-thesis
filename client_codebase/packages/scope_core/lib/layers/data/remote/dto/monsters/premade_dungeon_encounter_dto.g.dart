// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_dungeon_encounter_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PremadeDungeonEncounterDto _$PremadeDungeonEncounterDtoFromJson(
  Map<String, dynamic> json,
) => _PremadeDungeonEncounterDto(
  id: json['id'] as String,
  premadeDungeonId: json['premadeDungeonId'] as String,
  sortOrder: (json['sortOrder'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
);

Map<String, dynamic> _$PremadeDungeonEncounterDtoToJson(
  _PremadeDungeonEncounterDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'premadeDungeonId': instance.premadeDungeonId,
  'sortOrder': instance.sortOrder,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
};
