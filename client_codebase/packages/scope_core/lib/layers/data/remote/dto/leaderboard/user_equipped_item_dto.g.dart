// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_equipped_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserEquippedItemDto _$UserEquippedItemDtoFromJson(Map<String, dynamic> json) =>
    _UserEquippedItemDto(
      id: json['id'] as String,
      slot: $enumDecode(_$EquipmentSlotEnumMap, json['slot']),
      itemInstanceId: json['itemInstanceId'] as String,
      itemName: json['itemName'] as String,
      itemDescription: json['itemDescription'] as String,
      imagePath: json['imagePath'] as String,
      itemType: $enumDecode(_$ItemTypeEnumMap, json['itemType']),
      rarity: $enumDecode(_$ItemRarityEnumMap, json['rarity']),
      itemLevel: (json['itemLevel'] as num).toInt(),
      buyPrice: (json['buyPrice'] as num).toInt(),
      baseStats: json['baseStats'] as String,
      bonusStats: json['bonusStats'] as String,
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$UserEquippedItemDtoToJson(
  _UserEquippedItemDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'slot': _$EquipmentSlotEnumMap[instance.slot]!,
  'itemInstanceId': instance.itemInstanceId,
  'itemName': instance.itemName,
  'itemDescription': instance.itemDescription,
  'imagePath': instance.imagePath,
  'itemType': _$ItemTypeEnumMap[instance.itemType]!,
  'rarity': _$ItemRarityEnumMap[instance.rarity]!,
  'itemLevel': instance.itemLevel,
  'buyPrice': instance.buyPrice,
  'baseStats': instance.baseStats,
  'bonusStats': instance.bonusStats,
  'imageUrl': instance.imageUrl,
};

const _$EquipmentSlotEnumMap = {
  EquipmentSlot.weapon: 'weapon',
  EquipmentSlot.helmet: 'helmet',
  EquipmentSlot.armor: 'armor',
  EquipmentSlot.gloves: 'gloves',
  EquipmentSlot.shoes: 'shoes',
  EquipmentSlot.ring: 'ring',
  EquipmentSlot.necklace: 'necklace',
  EquipmentSlot.belt: 'belt',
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
