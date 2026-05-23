// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipped_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EquippedItemDto _$EquippedItemDtoFromJson(Map<String, dynamic> json) =>
    _EquippedItemDto(
      id: json['id'] as String,
      slot: $enumDecode(_$EquipmentSlotEnumMap, json['slot']),
      itemInstanceId: json['itemInstanceId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
    );

Map<String, dynamic> _$EquippedItemDtoToJson(_EquippedItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slot': _$EquipmentSlotEnumMap[instance.slot]!,
      'itemInstanceId': instance.itemInstanceId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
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
