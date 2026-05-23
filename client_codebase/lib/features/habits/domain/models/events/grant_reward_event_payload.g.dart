// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grant_reward_event_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GrantRewardEventPayload _$GrantRewardEventPayloadFromJson(
  Map<String, dynamic> json,
) => _GrantRewardEventPayload(
  goldAmount: (json['goldAmount'] as num).toInt(),
  expAmount: (json['expAmount'] as num).toInt(),
  reason: $enumDecode(_$RewardReasonEnumMap, json['reason']),
  occurredAt: DateTime.parse(json['occurredAt'] as String),
  silverAmount: (json['silverAmount'] as num?)?.toInt() ?? 0,
  idempotencyKey: json['idempotencyKey'] as String?,
);

Map<String, dynamic> _$GrantRewardEventPayloadToJson(
  _GrantRewardEventPayload instance,
) => <String, dynamic>{
  'goldAmount': instance.goldAmount,
  'expAmount': instance.expAmount,
  'reason': _$RewardReasonEnumMap[instance.reason]!,
  'occurredAt': instance.occurredAt.toIso8601String(),
  'silverAmount': instance.silverAmount,
  'idempotencyKey': instance.idempotencyKey,
};

const _$RewardReasonEnumMap = {
  RewardReason.pastHabitCompletion: 'pastHabitCompletion',
  RewardReason.habitCompletion: 'habitCompletion',
  RewardReason.goalCompletion: 'goalCompletion',
  RewardReason.journalEntryCreation: 'journalEntryCreation',
  RewardReason.shopPurchase: 'shopPurchase',
  RewardReason.questCompletion: 'questCompletion',
  RewardReason.sellItem: 'sellItem',
  RewardReason.arenaVictory: 'arenaVictory',
  RewardReason.arenaEntryPurchase: 'arenaEntryPurchase',
  RewardReason.shopReroll: 'shopReroll',
  RewardReason.questRetry: 'questRetry',
  RewardReason.checklistCompletion: 'checklistCompletion',
  RewardReason.achievementCompletion: 'achievementCompletion',
  RewardReason.earlySubGoalUnlock: 'earlySubGoalUnlock',
  RewardReason.infocardCompletion: 'infocardCompletion',
  RewardReason.dungeonVictory: 'dungeonVictory',
  RewardReason.wishlistPurchase: 'wishlistPurchase',
  RewardReason.taskCompletion: 'taskCompletion',
};
