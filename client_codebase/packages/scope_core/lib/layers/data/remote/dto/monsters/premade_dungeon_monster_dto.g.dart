// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_dungeon_monster_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PremadeDungeonMonsterDto _$PremadeDungeonMonsterDtoFromJson(
  Map<String, dynamic> json,
) => _PremadeDungeonMonsterDto(
  id: json['id'] as String,
  premadeDungeonEncounterId: json['premadeDungeonEncounterId'] as String,
  premadeMonsterId: json['premadeMonsterId'] as String,
  level: (json['level'] as num).toInt(),
  position: (json['position'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
  powerScalar: (json['powerScalar'] as num?)?.toDouble() ?? 1.0,
  isBoss: json['isBoss'] as bool? ?? false,
);

Map<String, dynamic> _$PremadeDungeonMonsterDtoToJson(
  _PremadeDungeonMonsterDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'premadeDungeonEncounterId': instance.premadeDungeonEncounterId,
  'premadeMonsterId': instance.premadeMonsterId,
  'level': instance.level,
  'position': instance.position,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
  'powerScalar': instance.powerScalar,
  'isBoss': instance.isBoss,
};
