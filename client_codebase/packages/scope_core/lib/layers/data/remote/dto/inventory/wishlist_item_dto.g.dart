// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WishlistItemDto _$WishlistItemDtoFromJson(Map<String, dynamic> json) =>
    _WishlistItemDto(
      id: json['id'] as String,
      name: json['name'] as String,
      silverPrice: (json['silverPrice'] as num).toInt(),
      status: $enumDecode(_$WishlistItemStatusEnumMap, json['status']),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
      imageFilename: json['imageFilename'] as String?,
      description: json['description'] as String?,
      purchasedAt: json['purchasedAt'] == null
          ? null
          : DateTime.parse(json['purchasedAt'] as String),
    );

Map<String, dynamic> _$WishlistItemDtoToJson(_WishlistItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'silverPrice': instance.silverPrice,
      'status': _$WishlistItemStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'imageFilename': instance.imageFilename,
      'description': instance.description,
      'purchasedAt': instance.purchasedAt?.toIso8601String(),
    };

const _$WishlistItemStatusEnumMap = {
  WishlistItemStatus.active: 'active',
  WishlistItemStatus.purchased: 'purchased',
};
