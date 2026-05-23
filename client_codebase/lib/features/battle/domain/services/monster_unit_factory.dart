import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/engine/damage_calculator.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/engine/monster_ai.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/services/encounter_budget_service.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope_core/utils/uuid_util.dart';

@injectable
class MonsterUnitFactory {
  MonsterUnitFactory(this._encounterBudgetService);

  final EncounterBudgetService _encounterBudgetService;

  // Convert a PremadeMonster to a BattleUnit. isBoss determines the reference unit (avatar
  // with equipment for bosses, soldier without equipment for regulars) and the combat mode
  // (basic-attack auto-battle for bosses, full AI+skills for regulars).
  BattleUnit create({
    required PremadeMonster monster,
    required int level,
    required FormationPosition position,
    double powerScalar = 1.0,
    bool isBoss = false,
    Random? random,
  }) {
    // Derive combat sheet directly from reference unit × balance ratio. No intermediate identity
    // attribute computation - the sheet is the final product, scaled from actual player power.
    final combatSheet = isBoss
        ? _encounterBudgetService.deriveBossMonsterSheet(
            level: level,
            archetypeWeights: monster.archetypeWeights,
            monsterClass: monster.monsterClass,
            powerScalar: powerScalar,
          )
        : _encounterBudgetService.deriveSoldierMonsterSheet(
            level: level,
            archetypeWeights: monster.archetypeWeights,
            monsterClass: monster.monsterClass,
            powerScalar: powerScalar,
          );

    // Placeholder identity attributes for BattleUnit (required field but not used for combat -
    // the combat sheet is authoritative).
    const placeholderStats = BattleCombatStats(
      armor: 1,
      strength: 1,
      intelligence: 1,
      speed: 1,
      luck: 1,
      vitality: 1,
    );

    final attackConfig =
        ClassAttackConfig.monsterAttacks[monster.monsterClass]!;

    if (isBoss) {
      return BattleUnit(
        id: createUuid(),
        name: monster.name,
        imagePath: monster.imagePath,
        side: BattleUnitSide.enemy,
        sourceType: BattleUnitType.monster,
        level: level,
        baseStats: placeholderStats,
        combatSheet: combatSheet,
        currentHp: combatSheet.maxHp,
        maxHp: combatSheet.maxHp,
        position: position,
        classAttackConfig: attackConfig,
        sourceEntityId: monster.id,
      );
    }

    final aiRandom = random ?? Random();
    final skillIds = SkillRegistry.monsterSkillIds(
      monsterId: monster.id,
      monsterClass: monster.monsterClass,
    );
    final skillCooldownTurns = <String, int>{
      for (final skillId in skillIds) skillId: 0,
    };

    return BattleUnit(
      id: createUuid(),
      name: monster.name,
      imagePath: monster.imagePath,
      side: BattleUnitSide.enemy,
      sourceType: BattleUnitType.monster,
      level: level,
      baseStats: placeholderStats,
      combatSheet: combatSheet,
      currentHp: combatSheet.maxHp,
      maxHp: combatSheet.maxHp,
      position: position,
      classAttackConfig: attackConfig,
      aiStrategy: ScoringAI(
        weights: MonsterAIWeights.getProfile(monster.monsterClass),
        random: aiRandom,
        attackConfig: attackConfig,
        damageCalculator: DamageCalculator(effectSystem: EffectSystem()),
        skillDefinitions: SkillRegistry.all,
      ),
      sourceEntityId: monster.id,
      skillIds: skillIds,
      skillCooldownTurns: skillCooldownTurns,
    );
  }
}
