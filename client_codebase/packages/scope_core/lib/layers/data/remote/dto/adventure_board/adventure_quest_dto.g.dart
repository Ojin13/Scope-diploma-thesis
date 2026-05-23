// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adventure_quest_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdventureQuestDto _$AdventureQuestDtoFromJson(Map<String, dynamic> json) =>
    _AdventureQuestDto(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      templateId: json['templateId'] as String,
      journeyImagePath: json['journeyImagePath'] as String,
      tier: $enumDecode(_$AdventureQuestTierEnumMap, json['tier']),
      maxSoldiers: (json['maxSoldiers'] as num).toInt(),
      hasSoldierPhase: json['hasSoldierPhase'] as bool,
      timerMinutes: (json['timerMinutes'] as num).toInt(),
      goldReward: (json['goldReward'] as num).toInt(),
      isCompleted: json['isCompleted'] as bool,
      isVictory: json['isVictory'] as bool,
      isDefeated: json['isDefeated'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
      revealAt: DateTime.parse(json['revealAt'] as String),
      avatarLevelAtActivation: (json['avatarLevelAtActivation'] as num?)
          ?.toInt(),
      timerEndTime: json['timerEndTime'] == null
          ? null
          : DateTime.parse(json['timerEndTime'] as String),
    );

Map<String, dynamic> _$AdventureQuestDtoToJson(_AdventureQuestDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'templateId': instance.templateId,
      'journeyImagePath': instance.journeyImagePath,
      'tier': _$AdventureQuestTierEnumMap[instance.tier]!,
      'maxSoldiers': instance.maxSoldiers,
      'hasSoldierPhase': instance.hasSoldierPhase,
      'timerMinutes': instance.timerMinutes,
      'goldReward': instance.goldReward,
      'isCompleted': instance.isCompleted,
      'isVictory': instance.isVictory,
      'isDefeated': instance.isDefeated,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'revealAt': instance.revealAt.toIso8601String(),
      'avatarLevelAtActivation': instance.avatarLevelAtActivation,
      'timerEndTime': instance.timerEndTime?.toIso8601String(),
    };

const _$AdventureQuestTierEnumMap = {
  AdventureQuestTier.bossFightOnly: 'bossFightOnly',
  AdventureQuestTier.multiPhase: 'multiPhase',
};
