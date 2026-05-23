// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'whats_new_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WhatsNewItemDto _$WhatsNewItemDtoFromJson(Map<String, dynamic> json) =>
    _WhatsNewItemDto(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      publishedAt: DateTime.parse(json['publishedAt'] as String),
      type: $enumDecode(_$WhatsNewTypeEnumMap, json['type']),
    );

Map<String, dynamic> _$WhatsNewItemDtoToJson(_WhatsNewItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'publishedAt': instance.publishedAt.toIso8601String(),
      'type': _$WhatsNewTypeEnumMap[instance.type]!,
    };

const _$WhatsNewTypeEnumMap = {
  WhatsNewType.promo: 'promo',
  WhatsNewType.changelog: 'changelog',
};
