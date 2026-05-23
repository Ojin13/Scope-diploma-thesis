import 'package:scope/features/battle/domain/models/battle_outcome.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/effect_delivery_mode.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/domain/models/timeline_entry.dart';
import 'package:scope/features/battle/domain/models/trigger_types.dart';

sealed class BattleEvent {
  const BattleEvent();
}

class TurnStarted extends BattleEvent {
  const TurnStarted({required this.unitId});

  final String unitId;
}

class TurnSkipped extends BattleEvent {
  const TurnSkipped({
    required this.unitId,
    required this.reason,
  });

  final String unitId;

  final String reason;
}

class DamageDealt extends BattleEvent {
  const DamageDealt({
    required this.attackerId,
    required this.targetId,
    required this.damage,
    required this.damageType,
    required this.isCritical,
    required this.wasDodged,
    required this.wasParried,
    required this.isKillShot,
  });

  final String attackerId;

  final String targetId;

  final int damage;

  final DamageType damageType;

  final bool isCritical;

  final bool wasDodged;

  final bool wasParried;

  final bool isKillShot;
}

class HealingApplied extends BattleEvent {
  const HealingApplied({
    required this.healerId,
    required this.targetId,
    required this.amount,
  });

  final String healerId;

  final String targetId;

  final int amount;
}

class EffectTriggered extends BattleEvent {
  const EffectTriggered({
    required this.unitId,
    required this.effectId,
    required this.triggerType,
    this.damage,
    this.statAffected,
  });

  final String unitId;

  final String effectId;

  final TriggerType triggerType;

  final int? damage;

  final StatType? statAffected;
}

class EffectApplied extends BattleEvent {
  const EffectApplied({
    required this.sourceId,
    required this.targetId,
    required this.effectId,
    required this.category,
    this.activeEffect,
    this.deliveryMode = EffectDeliveryMode.projectile,
  });

  final String sourceId;

  final String targetId;

  final String effectId;

  final EffectCategory category;

  final EffectDeliveryMode deliveryMode;

  final ActiveEffect? activeEffect;
}

class EffectExpired extends BattleEvent {
  const EffectExpired({
    required this.unitId,
    required this.effectId,
  });

  final String unitId;

  final String effectId;
}

class UnitDefeated extends BattleEvent {
  const UnitDefeated({
    required this.unitId,
    this.killerId,
  });

  final String unitId;

  final String? killerId;
}

class PositionSwapped extends BattleEvent {
  const PositionSwapped({
    required this.unitId,
    required this.targetId,
    required this.unitNewPosition,
    required this.targetNewPosition,
  });

  final String unitId;
  final String targetId;
  final FormationPosition unitNewPosition;
  final FormationPosition targetNewPosition;
}

class FormationShifted extends BattleEvent {
  const FormationShifted({
    required this.side,
    required this.newPositions,
  });

  final BattleUnitSide side;

  final Map<String, FormationPosition> newPositions;
}

class SkillUsed extends BattleEvent {
  const SkillUsed({
    required this.casterId,
    required this.skillId,
    required this.skillName,
    this.targetId,
  });

  final String casterId;

  final String skillId;

  final String skillName;

  // Optional primary target - used by visual effects that need to know which unit a skill
  // targets (e.g. tendril pulls). Null for self-cast or untargeted skills.
  final String? targetId;
}

class ChargesChanged extends BattleEvent {
  const ChargesChanged({
    required this.unitId,
    required this.newCharges,
    required this.change,
  });

  final String unitId;

  final int newCharges;

  final int change;
}

class StatusRemoved extends BattleEvent {
  const StatusRemoved({
    required this.unitId,
    required this.removedEffectId,
    required this.removedCategory,
  });

  final String unitId;

  final String removedEffectId;

  final EffectCategory removedCategory;
}

class BattleEnded extends BattleEvent {
  const BattleEnded({required this.outcome});

  final BattleOutcome outcome;
}

class TimelineChanged extends BattleEvent {
  const TimelineChanged({required this.preview});

  final List<TimelineEntry> preview;
}
