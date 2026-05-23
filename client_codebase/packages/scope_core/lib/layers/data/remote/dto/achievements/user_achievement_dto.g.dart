// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_achievement_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserAchievementDto _$UserAchievementDtoFromJson(Map<String, dynamic> json) =>
    _UserAchievementDto(
      id: json['id'] as String,
      achievementDefinitionId: json['achievementDefinitionId'] as String,
      achievedAt: DateTime.parse(json['achievedAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
    );

Map<String, dynamic> _$UserAchievementDtoToJson(_UserAchievementDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'achievementDefinitionId': instance.achievementDefinitionId,
      'achievedAt': instance.achievedAt.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
    };
