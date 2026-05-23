// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checklist_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChecklistItemDto _$ChecklistItemDtoFromJson(Map<String, dynamic> json) =>
    _ChecklistItemDto(
      id: json['id'] as String,
      itemType: $enumDecode(_$ChecklistItemTypeEnumMap, json['itemType']),
      isCompleted: json['isCompleted'] as bool,
      completedAtUtc: json['completedAtUtc'] == null
          ? null
          : DateTime.parse(json['completedAtUtc'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
    );

Map<String, dynamic> _$ChecklistItemDtoToJson(_ChecklistItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemType': _$ChecklistItemTypeEnumMap[instance.itemType]!,
      'isCompleted': instance.isCompleted,
      'completedAtUtc': instance.completedAtUtc?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
    };

const _$ChecklistItemTypeEnumMap = {
  ChecklistItemType.createCustomHabit: 'createCustomHabit',
  ChecklistItemType.getPremadeHabit: 'getPremadeHabit',
  ChecklistItemType.getBadHabit: 'getBadHabit',
  ChecklistItemType.createFirstTask: 'createFirstTask',
  ChecklistItemType.createFirstProject: 'createFirstProject',
  ChecklistItemType.createFirstCustomGoal: 'createFirstCustomGoal',
  ChecklistItemType.startFirstPremadeGoal: 'startFirstPremadeGoal',
  ChecklistItemType.saveRecoveryKey: 'saveRecoveryKey',
  ChecklistItemType.writeUnguidedJournalEntry: 'writeUnguidedJournalEntry',
  ChecklistItemType.writeGuidedJournalEntry: 'writeGuidedJournalEntry',
  ChecklistItemType.allocateSoldierSkillPoints: 'allocateSoldierSkillPoints',
  ChecklistItemType.equipFirstItem: 'equipFirstItem',
  ChecklistItemType.defeatPlayerInArena: 'defeatPlayerInArena',
  ChecklistItemType.completeFirstAdventureQuest: 'completeFirstAdventureQuest',
  ChecklistItemType.buyFirstShopItem: 'buyFirstShopItem',
  ChecklistItemType.addWishlistItem: 'addWishlistItem',
};
