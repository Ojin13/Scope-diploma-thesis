// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_infocard_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PremadeInfocardDto _$PremadeInfocardDtoFromJson(Map<String, dynamic> json) =>
    _PremadeInfocardDto(
      id: json['id'] as String,
      name: json['name'] as String,
      content: json['content'] as String,
      premadeGoalId: json['premadeGoalId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
      imagePath: json['imagePath'] as String?,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PremadeInfocardDtoToJson(_PremadeInfocardDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'content': instance.content,
      'premadeGoalId': instance.premadeGoalId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'imagePath': instance.imagePath,
      'sortOrder': instance.sortOrder,
    };
