// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_instance_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ItemInstanceDto _$ItemInstanceDtoFromJson(Map<String, dynamic> json) =>
    _ItemInstanceDto(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      imagePath: json['imagePath'] as String,
      itemType: $enumDecode(_$ItemTypeEnumMap, json['itemType']),
      baseStats: json['baseStats'] as String,
      bonusStats: json['bonusStats'] as String,
      buyPrice: (json['buyPrice'] as num).toInt(),
      itemLevel: (json['itemLevel'] as num).toInt(),
      rarity: $enumDecode(_$ItemRarityEnumMap, json['rarity']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$ItemInstanceDtoToJson(_ItemInstanceDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'imagePath': instance.imagePath,
      'itemType': _$ItemTypeEnumMap[instance.itemType]!,
      'baseStats': instance.baseStats,
      'bonusStats': instance.bonusStats,
      'buyPrice': instance.buyPrice,
      'itemLevel': instance.itemLevel,
      'rarity': _$ItemRarityEnumMap[instance.rarity]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'imageUrl': instance.imageUrl,
    };

const _$ItemTypeEnumMap = {
  ItemType.consumable: 'consumable',
  ItemType.weapon: 'weapon',
  ItemType.helmet: 'helmet',
  ItemType.shoes: 'shoes',
  ItemType.ring: 'ring',
  ItemType.armor: 'armor',
  ItemType.gloves: 'gloves',
  ItemType.necklace: 'necklace',
  ItemType.belt: 'belt',
};

const _$ItemRarityEnumMap = {
  ItemRarity.common: 'common',
  ItemRarity.rare: 'rare',
  ItemRarity.epic: 'epic',
  ItemRarity.legendary: 'legendary',
};
