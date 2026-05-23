// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_dungeon_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PremadeDungeonDto _$PremadeDungeonDtoFromJson(Map<String, dynamic> json) =>
    _PremadeDungeonDto(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
      backgroundImageIndex:
          (json['backgroundImageIndex'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PremadeDungeonDtoToJson(_PremadeDungeonDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'backgroundImageIndex': instance.backgroundImageIndex,
    };
