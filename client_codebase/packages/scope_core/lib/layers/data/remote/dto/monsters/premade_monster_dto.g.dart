// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_monster_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PremadeMonsterDto _$PremadeMonsterDtoFromJson(Map<String, dynamic> json) =>
    _PremadeMonsterDto(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      monsterClass: $enumDecode(
        _$MonsterClassTypeEnumMap,
        json['monsterClass'],
      ),
      armorWeight: (json['armorWeight'] as num).toInt(),
      strengthWeight: (json['strengthWeight'] as num).toInt(),
      intelligenceWeight: (json['intelligenceWeight'] as num).toInt(),
      speedWeight: (json['speedWeight'] as num).toInt(),
      luckWeight: (json['luckWeight'] as num).toInt(),
      vitalityWeight: (json['vitalityWeight'] as num).toInt(),
      imagePath: json['imagePath'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
      iconPath: json['iconPath'] as String?,
      element: json['element'] as String?,
    );

Map<String, dynamic> _$PremadeMonsterDtoToJson(_PremadeMonsterDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'monsterClass': _$MonsterClassTypeEnumMap[instance.monsterClass]!,
      'armorWeight': instance.armorWeight,
      'strengthWeight': instance.strengthWeight,
      'intelligenceWeight': instance.intelligenceWeight,
      'speedWeight': instance.speedWeight,
      'luckWeight': instance.luckWeight,
      'vitalityWeight': instance.vitalityWeight,
      'imagePath': instance.imagePath,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'iconPath': instance.iconPath,
      'element': instance.element,
    };

const _$MonsterClassTypeEnumMap = {
  MonsterClassType.brawler: 'brawler',
  MonsterClassType.magicalBeast: 'magicalBeast',
  MonsterClassType.shaman: 'shaman',
  MonsterClassType.flying: 'flying',
};
