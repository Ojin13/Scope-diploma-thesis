import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'adventure_quest.freezed.dart';

@freezed
abstract class AdventureQuest with _$AdventureQuest implements BaseModel {
  factory AdventureQuest({
    required String id,
    required String name,
    required String description,
    required String templateId,
    required String journeyImagePath,
    required AdventureQuestTier tier,
    required int maxSoldiers,
    required bool hasSoldierPhase,
    required int timerMinutes,
    required int goldReward,
    required bool isCompleted,
    required bool isVictory,
    required bool isDefeated,
    required bool isDeleted,
    required DateTime revealAt,
    int? avatarLevelAtActivation,
    DateTime? timerEndTime,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _AdventureQuest;

  AdventureQuest._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;

  bool get isActive => timerEndTime != null && !isCompleted && !isDefeated;

  bool get isReadyToFight =>
      timerEndTime != null &&
      MockableDate.utcNow().isAfter(timerEndTime!) &&
      !isCompleted &&
      !isDefeated;

  bool get isTimerRunning =>
      timerEndTime != null &&
      MockableDate.utcNow().isBefore(timerEndTime!) &&
      !isCompleted &&
      !isDefeated;

  Duration get remainingTime {
    if (timerEndTime == null) {
      return Duration.zero;
    }
    final remaining = timerEndTime!.difference(MockableDate.utcNow());
    return remaining.isNegative ? Duration.zero : remaining;
  }

  // 21% of gold reward, floored at 10g. scales with tier and level
  int get retryCost => max(10, (goldReward * 0.21).round());
}
