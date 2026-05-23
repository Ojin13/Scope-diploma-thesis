// Intentional abstract interface - HeuristicSoldierAI implements this so the bloc can depend
// on the interface and tests can swap in a fake strategy.
// ignore_for_file: one_member_abstracts
import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/engine/battle_engine.dart';
import 'package:scope/features/battle/domain/models/battle_action.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/effect_registry.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';

// Selects the best action for a player-controlled soldier on its turn. Used by both the real
// app (auto-battle mode) and the 3v3 soldier-phase simulation tests to keep balance
// experiments aligned with player-facing behavior.
abstract class SoldierAIStrategy {
  BattleAction selectAction(BattleEngine engine);
}

@LazySingleton(as: SoldierAIStrategy)
class HeuristicSoldierAI implements SoldierAIStrategy {
  const HeuristicSoldierAI();

  // Ally HP % below which the healer pre-empts its own tactical cascade to cast Healing Touch.
  // Mirrors BattleConstants.rescueHpThreshold semantics used by the monster AI.
  static const double _rescueHpThreshold = 0.35;

  @override
  BattleAction selectAction(BattleEngine engine) {
    final soldier = engine.state.activeUnit!;
    final allies = engine.state.alivePlayerUnits;
    final enemies = engine.state.aliveEnemyUnits;

    final alliesByHpPct = [...allies]
      ..sort(
        (a, b) => (a.currentHp / a.maxHp).compareTo(b.currentHp / b.maxHp),
      );
    final mostWounded = alliesByHpPct.first;
    final mostWoundedPct = mostWounded.currentHp / mostWounded.maxHp;

    if (soldier.position == FormationPosition.front &&
        soldier.currentHp < soldier.maxHp * 0.2) {
      final swapTargets = engine.getValidSwapTargets();
      final healthierBack = swapTargets.where(
        (u) =>
            u.position == FormationPosition.back && u.currentHp > u.maxHp * 0.5,
      );
      if (healthierBack.isNotEmpty) {
        return BattleAction(
          sourceId: soldier.id,
          type: ActionType.swap,
          targetId: healthierBack.first.id,
        );
      }
    }

    // Kill-shot priority: if any available skill finishes an enemy this turn, use the cheapest
    // one. Prevents the AI from idling on a basic attack while a backliner stays alive at 5% HP.
    final killShot = _findKillShot(engine, soldier, enemies);
    if (killShot != null) return killShot;

    final charges = soldier.currentCharges;
    BattleAction? chosen;

    switch (soldier.soldierClassType) {
      case SoldierClassType.knight:
        if (soldier.currentHp < soldier.maxHp * 0.3 &&
            !_hasEffect(soldier, EffectRegistry.shieldWallId)) {
          chosen = _trySkill(
            engine,
            soldier,
            SkillRegistry.shieldWall,
            targetId: soldier.id,
          );
          if (chosen == null && charges >= 3) break;
        }
        chosen ??= _trySkill(engine, soldier, SkillRegistry.heavyBlow);
        if (chosen == null &&
            mostWoundedPct < 0.5 &&
            mostWounded.id != soldier.id) {
          chosen = _trySkill(
            engine,
            soldier,
            SkillRegistry.taunt,
            targetId: soldier.id,
          );
        }

      case SoldierClassType.mage:
        chosen = _trySkill(engine, soldier, SkillRegistry.arcaneSurge);
        if (chosen == null && charges >= 4) break;
        if (chosen == null) {
          final frontEnemy = enemies.first;
          final alreadySlowed = _hasEffect(
            frontEnemy,
            EffectRegistry.frostSpikeId,
          );
          if (!alreadySlowed) {
            chosen = _trySkill(engine, soldier, SkillRegistry.frostSpike);
          }
        }
        if (chosen == null && enemies.length >= 2) {
          chosen = _trySkill(engine, soldier, SkillRegistry.fireball);
        }

      case SoldierClassType.healer:
        // Rescue-first: a critically wounded ally supersedes Come Closer and every other situational
        // skill. Keeping someone alive is always more valuable than repositioning an enemy.
        if (mostWoundedPct < _rescueHpThreshold) {
          chosen = _trySkill(
            engine,
            soldier,
            SkillRegistry.healingTouch,
            targetId: mostWounded.id,
          );
          if (chosen != null) break;
        }
        final backlineEnemy = enemies
            .where((u) => u.position != FormationPosition.front)
            .toList();
        if (enemies.length >= 2 && backlineEnemy.isNotEmpty) {
          chosen = _trySkill(
            engine,
            soldier,
            SkillRegistry.healerComeCloser,
            targetId: backlineEnemy.first.id,
          );
          if (chosen == null && charges >= 4) break;
        }
        if (chosen == null && mostWoundedPct < 0.6) {
          chosen = _trySkill(
            engine,
            soldier,
            SkillRegistry.healingTouch,
            targetId: mostWounded.id,
          );
        }
        if (chosen == null) {
          final debuffedAlly = allies.where(
            (u) => u.activeEffects.any(
              (e) => e.category == EffectCategory.debuff,
            ),
          );
          if (debuffedAlly.isNotEmpty) {
            chosen = _trySkill(
              engine,
              soldier,
              SkillRegistry.purify,
              targetId: debuffedAlly.first.id,
            );
          }
        }

      case SoldierClassType.bard:
        // Rallying Anthem / War Cry both target allAllies (which includes the caster), so checking
        // for the effect on the bard itself is a reliable party-wide "already buffed" check.
        if (!_hasEffect(soldier, EffectRegistry.rallyingAnthemId)) {
          chosen = _trySkill(engine, soldier, SkillRegistry.rallyingAnthem);
        }
        if (chosen == null && charges >= 3) break;
        if (chosen == null && !_hasEffect(soldier, EffectRegistry.warCryId)) {
          chosen = _trySkill(engine, soldier, SkillRegistry.warCry);
        }
        chosen ??= _trySkill(engine, soldier, SkillRegistry.discordantNote);

      case null:
        break;
    }

    if (chosen != null) return chosen;

    // Fallback: cast the class's basic attack (the skill tagged with isBasicAttack). Attacks
    // always route through the skill pipeline now; there is no separate "basic attack" action
    // type.
    final basicAttack = SkillRegistry.basicAttackForSkillIds(soldier.skillIds);
    if (basicAttack == null) {
      return BattleAction(sourceId: soldier.id, type: ActionType.skipTurn);
    }
    final targets = engine.getValidTargets(basicAttack.targetScope);
    if (targets.isEmpty) {
      return BattleAction(sourceId: soldier.id, type: ActionType.skipTurn);
    }

    return BattleAction(
      sourceId: soldier.id,
      type: ActionType.useSkill,
      skillId: basicAttack.id,
      targetId: targets.first.id,
    );
  }

  BattleAction? _findKillShot(
    BattleEngine engine,
    BattleUnit soldier,
    List<BattleUnit> enemies,
  ) {
    if (enemies.isEmpty) return null;

    final candidates =
        soldier.skillIds
            .map((id) => SkillRegistry.all[id])
            .whereType<SkillDefinition>()
            .where((def) => def.effects.any((e) => e is DealDamage))
            .where((def) => engine.canCastSkill(def))
            .where((def) => (soldier.skillCooldownTurns[def.id] ?? 0) <= 0)
            .toList()
          ..sort((a, b) => a.chargeCost.compareTo(b.chargeCost));

    for (final skill in candidates) {
      final validTargets = engine.getValidTargets(skill.targetScope);
      for (final target in validTargets) {
        final dmg = _estimateDamage(soldier, target, skill);
        if (dmg >= target.currentHp) {
          return BattleAction(
            sourceId: soldier.id,
            type: ActionType.useSkill,
            skillId: skill.id,
            targetId: target.id,
          );
        }
      }
    }
    return null;
  }

  // Lightweight expected-damage estimate for a skill's DealDamage effects. Ignores crit,
  // dodge, and parry - precise enough for a "will this finish them?" check.
  int _estimateDamage(
    BattleUnit attacker,
    BattleUnit target,
    SkillDefinition skill,
  ) {
    var total = 0;
    for (final effect in skill.effects) {
      if (effect is DealDamage) {
        final basePower = effect.damageType == DamageType.physical
            ? attacker.combatSheet.attackPower
            : attacker.combatSheet.magicPower;
        final dr = effect.damageType == DamageType.physical
            ? target.combatSheet.physicalDamageReduction
            : target.combatSheet.magicDamageReduction;
        total += (basePower * effect.multiplier * (1 - dr)).round();
      }
    }
    return total;
  }

  bool _hasEffect(BattleUnit unit, String effectId) {
    return unit.activeEffects.any((e) => e.id == effectId);
  }

  BattleAction? _trySkill(
    BattleEngine engine,
    BattleUnit soldier,
    SkillDefinition skillDef, {
    String? targetId,
  }) {
    if (!engine.canCastSkill(skillDef)) return null;
    if ((soldier.skillCooldownTurns[skillDef.id] ?? 0) > 0) return null;

    final targets = engine.getValidTargets(skillDef.targetScope);
    if (targets.isEmpty) return null;

    return BattleAction(
      sourceId: soldier.id,
      type: ActionType.useSkill,
      skillId: skillDef.id,
      targetId: targetId ?? targets.first.id,
    );
  }
}
