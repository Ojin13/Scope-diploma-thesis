// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'arena_fight_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ArenaFightDto _$ArenaFightDtoFromJson(Map<String, dynamic> json) =>
    _ArenaFightDto(
      id: json['id'] as String,
      opponentId: json['opponentId'] as String,
      isVictory: json['isVictory'] as bool,
      numberOfTurns: (json['numberOfTurns'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
    );

Map<String, dynamic> _$ArenaFightDtoToJson(_ArenaFightDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'opponentId': instance.opponentId,
      'isVictory': instance.isVictory,
      'numberOfTurns': instance.numberOfTurns,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
    };
