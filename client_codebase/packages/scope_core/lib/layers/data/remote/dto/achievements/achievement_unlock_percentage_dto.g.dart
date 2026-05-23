// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement_unlock_percentage_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AchievementUnlockPercentageDto _$AchievementUnlockPercentageDtoFromJson(
  Map<String, dynamic> json,
) => _AchievementUnlockPercentageDto(
  achievementDefinitionId: json['achievementDefinitionId'] as String,
  unlockPercentage: (json['unlockPercentage'] as num).toDouble(),
);

Map<String, dynamic> _$AchievementUnlockPercentageDtoToJson(
  _AchievementUnlockPercentageDto instance,
) => <String, dynamic>{
  'achievementDefinitionId': instance.achievementDefinitionId,
  'unlockPercentage': instance.unlockPercentage,
};
