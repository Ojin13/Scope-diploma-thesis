// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'soldier_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SoldierDto _$SoldierDtoFromJson(Map<String, dynamic> json) => _SoldierDto(
  id: json['id'] as String,
  habitId: json['habitId'] as String,
  name: json['name'] as String,
  soldierClass: $enumDecode(_$SoldierClassTypeEnumMap, json['soldierClass']),
  armor: (json['armor'] as num).toInt(),
  strength: (json['strength'] as num).toInt(),
  intelligence: (json['intelligence'] as num).toInt(),
  speed: (json['speed'] as num).toInt(),
  luck: (json['luck'] as num).toInt(),
  vitality: (json['vitality'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
);

Map<String, dynamic> _$SoldierDtoToJson(_SoldierDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'habitId': instance.habitId,
      'name': instance.name,
      'soldierClass': _$SoldierClassTypeEnumMap[instance.soldierClass]!,
      'armor': instance.armor,
      'strength': instance.strength,
      'intelligence': instance.intelligence,
      'speed': instance.speed,
      'luck': instance.luck,
      'vitality': instance.vitality,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
    };

const _$SoldierClassTypeEnumMap = {
  SoldierClassType.knight: 'knight',
  SoldierClassType.mage: 'mage',
  SoldierClassType.healer: 'healer',
  SoldierClassType.bard: 'bard',
};
