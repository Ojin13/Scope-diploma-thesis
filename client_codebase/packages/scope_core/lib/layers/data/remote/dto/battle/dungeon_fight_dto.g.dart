// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dungeon_fight_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DungeonFightDto _$DungeonFightDtoFromJson(Map<String, dynamic> json) =>
    _DungeonFightDto(
      id: json['id'] as String,
      dungeonId: json['dungeonId'] as String,
      isVictory: json['isVictory'] as bool,
      numberOfAttempts: (json['numberOfAttempts'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
    );

Map<String, dynamic> _$DungeonFightDtoToJson(_DungeonFightDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'dungeonId': instance.dungeonId,
      'isVictory': instance.isVictory,
      'numberOfAttempts': instance.numberOfAttempts,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
    };
