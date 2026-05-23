// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_entry_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InventoryEntryDto _$InventoryEntryDtoFromJson(Map<String, dynamic> json) =>
    _InventoryEntryDto(
      id: json['id'] as String,
      itemId: json['itemId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
    );

Map<String, dynamic> _$InventoryEntryDtoToJson(_InventoryEntryDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemId': instance.itemId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
    };
