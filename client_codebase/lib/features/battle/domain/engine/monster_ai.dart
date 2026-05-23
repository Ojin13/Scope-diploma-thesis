import 'dart:math';

import 'package:scope/features/battle/domain/engine/damage_calculator.dart';
import 'package:scope/features/battle/domain/engine/position_manager.dart';
import 'package:scope/features/battle/domain/engine/target_resolver.dart';
import 'package:scope/features/battle/domain/models/ai_strategy.dart';
import 'package:scope/features/battle/domain/models/ai_weight_profile.dart';
import 'package:scope/features/battle/domain/models/battle_action.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/battle_state.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';

class ScoredAction {
  const ScoredAction({
    required this.action,
    required this.score,
  });

  final BattleAction action;
  final double score;
}

// Scoring-based AI with data-driven weight profiles. Evaluates all valid action options
// (basic attack + skills), then picks from the top scored options with weighted randomness.
class ScoringAI implements AIStrategy {
  ScoringAI({
    required this.weights,
    required Random random,
    required this.attackConfig,
    required this.damageCalculator,
    this.skillDefinitions = const {},
    PositionManager? positionManager,
    TargetResolver? targetResolver,
  }) : _random = random,
       _targetResolver = targetResolver ?? TargetResolver(positionManager);

  final AIWeightProfile weights;
  final ClassAttackConfig attackConfig;
  final DamageCalculator damageCalculator;
  final Map<String, SkillDefinition> skillDefinitions;

  final Random _random;
  final TargetResolver _targetResolver;

  @override
  BattleAction selectAction(
    BattleUnit self,
    BattleState state, {
    BattleUnit? tauntTarget,
  }) {
    final options = _buildSkillOptions(self, state, tauntTarget);

    if (options.isEmpty) {
      // Emergency fallback: cast the basic-attack skill at the first live enemy, or skip if none
      // exist. Reached only when every option scored to zero (e.g. every target is dead or every
      // skill is on cooldown and no basic attack is in the loadout).
      final enemies = state.alivePlayerUnits;
      final basicAttack = SkillRegistry.basicAttackForSkillIds(self.skillIds);
      if (enemies.isEmpty || basicAttack == null) {
        return BattleAction(sourceId: self.id, type: ActionType.skipTurn);
      }
      return BattleAction(
        sourceId: self.id,
        type: ActionType.useSkill,
        skillId: basicAttack.id,
        targetId: enemies.first.id,
      );
    }

    options.sort((a, b) => b.score.compareTo(a.score));
    return _selectWithRandomness(options);
  }

  List<ScoredAction> _buildSkillOptions(
    BattleUnit self,
    BattleState state,
    BattleUnit? tauntTarget,
  ) {
    if (self.skillIds.isEmpty || skillDefinitions.isEmpty) {
      return const [];
    }

    final options = <ScoredAction>[];

    for (final skillId in self.skillIds) {
      final skillDef = skillDefinitions[skillId];
      if (skillDef == null) {
        continue;
      }
      if (!_canMonsterUseSkill(self, skillDef)) {
        continue;
      }

      var targets = _resolveTargetsForSkill(
        self: self,
        state: state,
        skillDef: skillDef,
        tauntTarget: tauntTarget,
      );
      if (targets.isEmpty) {
        continue;
      }

      // ForcePositionSwap: bypass taunt, pick squishiest non-front target.
      if (_containsForcePositionSwap(skillDef)) {
        targets = _resolveTargetsForSkill(
          self: self,
          state: state,
          skillDef: skillDef,
          tauntTarget: null,
        );
        final pullTarget = _selectBestPullTarget(targets);
        if (pullTarget == null) continue;
        targets = [pullTarget];
      }

      if (skillDef.isSingleTarget) {
        for (final target in targets) {
          final score = _skillScore(
            caster: self,
            skillDef: skillDef,
            targets: [target],
          );
          if (score <= 0) {
            continue;
          }
          options.add(
            ScoredAction(
              action: BattleAction(
                sourceId: self.id,
                type: ActionType.useSkill,
                targetId: target.id,
                skillId: skillDef.id,
              ),
              score: score,
            ),
          );
        }
      } else {
        final score = _skillScore(
          caster: self,
          skillDef: skillDef,
          targets: targets,
        );
        if (score <= 0) {
          continue;
        }
        options.add(
          ScoredAction(
            action: BattleAction(
              sourceId: self.id,
              type: ActionType.useSkill,
              skillId: skillDef.id,
            ),
            score: score,
          ),
        );
      }
    }

    return options;
  }

  bool _canMonsterUseSkill(BattleUnit self, SkillDefinition skillDef) {
    if (skillDef.costsCharges) {
      return false;
    }

    final remainingCooldown = self.skillCooldownTurns[skillDef.id] ?? 0;
    return remainingCooldown <= 0;
  }

  List<BattleUnit> _resolveTargetsForSkill({
    required BattleUnit self,
    required BattleState state,
    required SkillDefinition skillDef,
    required BattleUnit? tauntTarget,
  }) {
    return _targetResolver.candidates(
      caster: self,
      skillDef: skillDef,
      state: state,
      tauntTarget: tauntTarget,
    );
  }

  double _skillScore({
    required BattleUnit caster,
    required SkillDefinition skillDef,
    required List<BattleUnit> targets,
  }) {
    var score = 0.0;

    for (final effect in skillDef.effects) {
      switch (effect) {
        case DealDamage(:final damageType, :final multiplier):
          var totalDamageScore = 0.0;
          for (final target in targets) {
            final estimatedDamage = _estimateDamage(
              attacker: caster,
              target: target,
              damageType: damageType,
              multiplier: multiplier,
            );
            totalDamageScore += _damageScore(
              estimatedDamage: estimatedDamage,
              targetCurrentHp: target.currentHp,
            );
          }
          final aoeMultiplier = targets.length > 1 ? weights.aoeWeight : 1.0;
          score += totalDamageScore * aoeMultiplier;

        case ApplyHeal(
          :final scalingStat,
          :final multiplier,
          :final maxHpCapPercent,
          :final healsCaster,
        ):
          if (healsCaster) {
            score += _healScore(
              caster: caster,
              target: caster,
              scalingStat: scalingStat,
              multiplier: multiplier,
              maxHpCapPercent: maxHpCapPercent,
            );
          } else {
            for (final target in targets) {
              score += _healScore(
                caster: caster,
                target: target,
                scalingStat: scalingStat,
                multiplier: multiplier,
                maxHpCapPercent: maxHpCapPercent,
              );
            }
          }

        case ApplyStatus(:final magnitude, :final duration):
          final base = weights.statusWeight;
          final magnitudeWeight = magnitude.abs().clamp(0.1, 1.0);
          score += base * magnitudeWeight * duration * targets.length;

        case ForceTarget(:final duration):
          final base = weights.statusWeight;
          score += base * duration;

        case RemoveStatus(:final targetCategory):
          if (targetCategory == EffectCategory.debuff) {
            final debuffedTargets = targets.where((target) {
              return target.activeEffects.any(
                (activeEffect) =>
                    activeEffect.category == EffectCategory.debuff,
              );
            }).length;
            score += weights.statusWeight * debuffedTargets;
          }
        case ForcePositionSwap():
          // Target already validated by _selectBestPullTarget - score the disruption value based on
          // statusWeight.
          score += weights.statusWeight * 1.5;
      }
    }

    // Penalize repeating the exact same action as last turn to reduce monotonous combat
    // patterns. Stronger penalty than the old flat -2.
    if (skillDef.id == caster.lastActionSkillId) {
      score -= weights.repeatPenalty;
    }

    return score;
  }

  double _damageScore({
    required double estimatedDamage,
    required int targetCurrentHp,
  }) {
    var score = estimatedDamage * weights.damageWeight;
    if (estimatedDamage >= targetCurrentHp) {
      score += weights.killBonus;
    }
    return score;
  }

  double _healScore({
    required BattleUnit caster,
    required BattleUnit target,
    required StatType scalingStat,
    required double multiplier,
    required double maxHpCapPercent,
  }) {
    final missingHp = target.maxHp - target.currentHp;
    if (missingHp <= 0) {
      return 0;
    }

    final scalingValue = switch (scalingStat) {
      StatType.armor => caster.combatSheet.armorRating.toDouble(),
      StatType.strength => caster.combatSheet.attackPower.toDouble(),
      StatType.intelligence => caster.combatSheet.magicPower.toDouble(),
      StatType.speed => caster.combatSheet.speedRating.toDouble(),
      StatType.damageReduction => caster.combatSheet.armorRating.toDouble(),
      // Luck and vitality are consumed at derivation time; no heal skill should scale from them.
      StatType.luck || StatType.vitality || StatType.dodge => 0,
    };

    final rawHeal = scalingValue * multiplier;
    final cappedByTargetMax = target.maxHp * maxHpCapPercent;
    final estimatedHeal = rawHeal.clamp(0, cappedByTargetMax).toDouble();
    final effectiveHeal = estimatedHeal > missingHp
        ? missingHp.toDouble()
        : estimatedHeal;

    var score = effectiveHeal * weights.healWeight;

    final hpThreshold = (target.maxHp * BattleConstants.rescueHpThreshold)
        .round();
    if (target.currentHp <= hpThreshold) {
      score += weights.rescueBonus;
    }

    return score;
  }

  double _estimateDamage({
    required BattleUnit attacker,
    required BattleUnit target,
    required DamageType damageType,
    required double multiplier,
  }) {
    return damageCalculator.estimateDeterministic(
      attacker: attacker,
      defender: target,
      damageType: damageType,
      skillMultiplier: multiplier,
    );
  }

  // ForcePositionSwap helpers

  bool _containsForcePositionSwap(SkillDefinition skillDef) {
    return skillDef.effects.any((e) => e is ForcePositionSwap);
  }

  // Select the squishiest non-front enemy unit as pull target. Returns null if no valid target
  // exists (all at front, only 1 alive, or squishiest non-front is tougher than the current
  // frontliner).
  BattleUnit? _selectBestPullTarget(List<BattleUnit> targets) {
    final nonFront = targets
        .where((u) => u.position != FormationPosition.front)
        .toList();
    if (nonFront.isEmpty) return null;

    final frontUnit = targets
        .where((u) => u.position == FormationPosition.front)
        .firstOrNull;
    if (frontUnit == null) return null;

    // Pick squishiest non-front unit (lowest effective toughness).
    nonFront.sort(
      (a, b) => _effectiveToughness(a).compareTo(_effectiveToughness(b)),
    );
    final squishiest = nonFront.first;

    if (_effectiveToughness(squishiest) >= _effectiveToughness(frontUnit)) {
      return null;
    }

    return squishiest;
  }

  // Structural toughness: maxHp scaled by physical damage reduction.
  double _effectiveToughness(BattleUnit unit) {
    return unit.maxHp * (1 + unit.combatSheet.physicalDamageReduction);
  }

  BattleAction _selectWithRandomness(List<ScoredAction> options) {
    final topOptions = options.take(3).toList();
    final totalScore = topOptions.fold<double>(0, (sum, option) {
      return sum + option.score;
    });

    if (totalScore <= 0) {
      return topOptions.first.action;
    }

    var roll = _random.nextDouble() * totalScore;
    for (final option in topOptions) {
      roll -= option.score;
      if (roll <= 0) {
        return option.action;
      }
    }

    return topOptions.last.action;
  }
}

// Default weight profiles per monster class. Boss monsters do not use AI (boss phase is
// basic-attack-only auto-battle), so there is no boss profile here.
abstract class MonsterAIWeights {
  static const Map<MonsterClassType, AIWeightProfile> profiles = {
    MonsterClassType.brawler: AIWeightProfile(
      aoeWeight: 0.8,
      healWeight: 0.7,
      rescueBonus: 20,
      repeatPenalty: 2,
    ),
    MonsterClassType.magicalBeast: AIWeightProfile(
      killBonus: 90,
      damageWeight: 1,
      aoeWeight: 1.2,
      healWeight: 0.6,
      rescueBonus: 15,
      statusWeight: 7,
      repeatPenalty: 2,
    ),
    MonsterClassType.shaman: AIWeightProfile(
      killBonus: 70,
      damageWeight: 0.3,
      aoeWeight: 0.7,
      healWeight: 1.4,
      rescueBonus: 35,
      statusWeight: 7,
      repeatPenalty: 1,
    ),
    MonsterClassType.flying: AIWeightProfile(
      killBonus: 95,
      damageWeight: 0.9,
      aoeWeight: 1,
      healWeight: 0.6,
      rescueBonus: 15,
      statusWeight: 10,
      repeatPenalty: 2,
    ),
  };

  static AIWeightProfile getProfile(MonsterClassType classType) {
    return profiles[classType] ?? profiles[MonsterClassType.brawler]!;
  }
}
