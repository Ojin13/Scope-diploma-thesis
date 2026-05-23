// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adventure_quest_monster_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdventureQuestMonsterDto _$AdventureQuestMonsterDtoFromJson(
  Map<String, dynamic> json,
) => _AdventureQuestMonsterDto(
  id: json['id'] as String,
  adventureQuestId: json['adventureQuestId'] as String,
  premadeMonsterId: json['premadeMonsterId'] as String,
  level: (json['level'] as num).toInt(),
  position: (json['position'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
  userId: json['userId'] as String?,
  powerScalar: (json['powerScalar'] as num?)?.toDouble() ?? 1.0,
  isBoss: json['isBoss'] as bool? ?? false,
);

Map<String, dynamic> _$AdventureQuestMonsterDtoToJson(
  _AdventureQuestMonsterDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'adventureQuestId': instance.adventureQuestId,
  'premadeMonsterId': instance.premadeMonsterId,
  'level': instance.level,
  'position': instance.position,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isDeleted': instance.isDeleted,
  'userId': instance.userId,
  'powerScalar': instance.powerScalar,
  'isBoss': instance.isBoss,
};
