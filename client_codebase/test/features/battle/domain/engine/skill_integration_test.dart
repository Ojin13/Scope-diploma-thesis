import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/engine/battle_engine.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/ai_strategy.dart';
import 'package:scope/features/battle/domain/models/battle_action.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_state.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/effect_delivery_mode.dart';
import 'package:scope/features/battle/domain/models/effect_registry.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/domain/models/target_scope.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';

import '../../helpers/basic_attack_test_helper.dart';

final Map<String, SkillDefinition> _testSkillDefs = {};

const _defaultBaseline = UnitBaseline(
  attackPower: 9,
  magicPower: 3,
  armorPoints: 2,
  magicDefensePoints: 1,
  maxHp: 120,
  speedPoints: 0,
  luckPoints: 0,
  baseDodgeChance: 0,
  basePhysicalDr: 0,
  baseMagicDr: 0,
  armorPenetration: 0,
  critDamageMultiplier: 1.5,
  magicDamageMultiplier: 1,
);

class _SimpleAttackAI implements AIStrategy {
  @override
  BattleAction selectAction(
    BattleUnit self,
    BattleState state, {
    BattleUnit? tauntTarget,
  }) {
    final target = tauntTarget ?? state.alivePlayerUnits.first;
    final defs = {..._testSkillDefs, ...SkillRegistry.all};
    final basicSkill = self.skillIds
        .map((id) => defs[id])
        .firstWhere(
          (def) => def != null && def.isBasicAttack,
          orElse: () => null,
        );
    return BattleAction(
      sourceId: self.id,
      type: ActionType.useSkill,
      skillId: basicSkill?.id ?? basicAttackSkillIdFor(self.id),
      targetId: target.id,
    );
  }
}

class _FixedSkillAI implements AIStrategy {
  const _FixedSkillAI(this.skillId);

  final String skillId;

  @override
  BattleAction selectAction(
    BattleUnit self,
    BattleState state, {
    BattleUnit? tauntTarget,
  }) {
    final target = tauntTarget ?? state.alivePlayerUnits.first;
    return BattleAction(
      sourceId: self.id,
      type: ActionType.useSkill,
      skillId: skillId,
      targetId: target.id,
    );
  }
}

BattleUnit createPlayerUnit({
  String? id,
  String name = 'Player',
  int hp = 100,
  int armor = 0,
  int strength = 10,
  int intelligence = 5,
  int speed = 10,
  int luck = 0,
  int currentCharges = BattleConstants.startingCharges,
  FormationPosition position = FormationPosition.front,
  ClassAttackConfig attackConfig = const ClassAttackConfig(),
  TargetScope basicAttackTargetScope = TargetScope.singleFrontOnly,
  DamageType basicAttackDamageType = DamageType.physical,
  double basicAttackMultiplier = 1,
  List<String> skillIds = const [],
}) {
  final baseStats = BattleCombatStats(
    armor: armor,
    strength: strength,
    intelligence: intelligence,
    speed: speed,
    luck: luck,
    vitality: hp ~/ 10,
  );
  final resolvedId = id ?? 'player_${_idCounter++}';
  final basicSkill = buildTestBasicAttackSkill(
    unitId: resolvedId,
    targetScope: basicAttackTargetScope,
    damageType: basicAttackDamageType,
    damageMultiplier: basicAttackMultiplier,
  );
  _testSkillDefs[basicSkill.id] = basicSkill;
  final resolvedSkillIds = [basicSkill.id, ...skillIds];
  return BattleUnit(
    id: resolvedId,
    name: name,
    imagePath: 'test.png',
    side: BattleUnitSide.player,
    sourceType: BattleUnitType.soldier,
    baseStats: baseStats,
    combatSheet: _combatSheetService.derive(
      baseline: _defaultBaseline,
      identityAttributes: baseStats,
    ),
    currentHp: hp,
    maxHp: hp,
    position: position,
    currentCharges: currentCharges,
    classAttackConfig: attackConfig,
    skillIds: resolvedSkillIds,
  );
}

BattleUnit createEnemyUnit({
  String? id,
  String name = 'Enemy',
  int hp = 50,
  int armor = 0,
  int strength = 8,
  int intelligence = 5,
  int speed = 5,
  int luck = 0,
  FormationPosition position = FormationPosition.front,
  ClassAttackConfig attackConfig = const ClassAttackConfig(),
  TargetScope basicAttackTargetScope = TargetScope.singleFrontOnly,
  DamageType basicAttackDamageType = DamageType.physical,
  double basicAttackMultiplier = 1,
  AIStrategy? aiStrategy,
  List<String> skillIds = const [],
  Map<String, int> skillCooldownTurns = const {},
}) {
  final baseStats = BattleCombatStats(
    armor: armor,
    strength: strength,
    intelligence: intelligence,
    speed: speed,
    luck: luck,
    vitality: hp ~/ 10,
  );
  final resolvedId = id ?? 'enemy_${_idCounter++}';
  final basicSkill = buildTestBasicAttackSkill(
    unitId: resolvedId,
    targetScope: basicAttackTargetScope,
    damageType: basicAttackDamageType,
    damageMultiplier: basicAttackMultiplier,
  );
  _testSkillDefs[basicSkill.id] = basicSkill;
  final resolvedSkillIds = [basicSkill.id, ...skillIds];
  return BattleUnit(
    id: resolvedId,
    name: name,
    imagePath: 'test.png',
    side: BattleUnitSide.enemy,
    sourceType: BattleUnitType.monster,
    baseStats: baseStats,
    combatSheet: _combatSheetService.derive(
      baseline: _defaultBaseline,
      identityAttributes: baseStats,
    ),
    currentHp: hp,
    maxHp: hp,
    position: position,
    classAttackConfig: attackConfig,
    aiStrategy: aiStrategy ?? _SimpleAttackAI(),
    skillIds: resolvedSkillIds,
    skillCooldownTurns: skillCooldownTurns,
  );
}

List<T> eventsOfType<T extends BattleEvent>(List<BattleEvent> events) {
  return events.whereType<T>().toList();
}

int _idCounter = 0;
final _combatSheetService = CombatSheetService();

void main() {
  setUp(() {
    _idCounter = 0;
  });

  group('Knight Taunt', () {
    test('enemy forced to attack Knight instead of back-line Mage', () {
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 20,
        hp: 200,
        armor: 10,
        currentCharges: 4,
        skillIds: [SkillRegistry.taunt.id],
      );
      final mage = createPlayerUnit(
        id: 'mage',
        speed: 15,
        hp: 60,
        strength: 5,
        intelligence: 15,
        position: FormationPosition.back,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        speed: 10,
        hp: 500,
      );

      final engine = BattleEngine(
        playerUnits: [knight, mage],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      expect(engine.state.activeUnit?.id, 'knight');

      final tauntResult = engine.executePlayerAction(
        BattleAction(
          sourceId: 'knight',
          type: ActionType.useSkill,
          skillId: SkillRegistry.taunt.id,
        ),
      );

      final skillUsedEvents = eventsOfType<SkillUsed>(tauntResult.events);
      expect(
        skillUsedEvents.any((e) => e.skillId == SkillRegistry.taunt.id),
        isTrue,
      );

      final effectApplied = eventsOfType<EffectApplied>(tauntResult.events);
      expect(
        effectApplied.any(
          (e) => e.effectId == EffectRegistry.tauntId && e.targetId == 'knight',
        ),
        isTrue,
      );

      final knightUnit = engine.state.units['knight']!;
      expect(
        knightUnit.activeEffects.any((e) => e.id == EffectRegistry.tauntId),
        isTrue,
      );

      expect(engine.state.activeUnit?.id, 'mage');
      final mageResult = engine.executePlayerAction(
        basicAttackActionById('mage', targetId: enemy.id),
      );

      final enemyDamage = eventsOfType<DamageDealt>(
        mageResult.events,
      ).where((e) => e.attackerId == 'enemy').toList();
      expect(enemyDamage, isNotEmpty);

      for (final dmg in enemyDamage) {
        expect(
          dmg.targetId,
          'knight',
          reason: 'Enemy should target Knight due to taunt, not Mage',
        );
      }
    });

    test('Knight at back swaps to front and pulls front ally to back', () {
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 30,
        hp: 200,
        currentCharges: 4,
        position: FormationPosition.back,
        skillIds: [SkillRegistry.taunt.id],
      );
      final ally = createPlayerUnit(
        id: 'ally',
        hp: 200,
      );

      final engine = BattleEngine(
        playerUnits: [knight, ally],
        enemyUnits: [createEnemyUnit(id: 'enemy', hp: 500, speed: 1)],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'knight',
          type: ActionType.useSkill,
          skillId: SkillRegistry.taunt.id,
        ),
      );

      final swaps = eventsOfType<PositionSwapped>(result.events);
      expect(swaps, hasLength(1));
      expect(swaps.first.unitId, 'knight');
      expect(swaps.first.targetId, 'ally');
      expect(swaps.first.unitNewPosition, FormationPosition.front);
      expect(swaps.first.targetNewPosition, FormationPosition.back);

      expect(
        engine.state.units['knight']!.position,
        FormationPosition.front,
      );
      expect(
        engine.state.units['ally']!.position,
        FormationPosition.back,
      );

      final effectApplied = eventsOfType<EffectApplied>(result.events);
      expect(
        effectApplied.any(
          (e) => e.effectId == EffectRegistry.tauntId && e.targetId == 'knight',
        ),
        isTrue,
      );
    });

    test('Knight at middle swaps to front, ally moves to middle', () {
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 30,
        hp: 200,
        currentCharges: 4,
        position: FormationPosition.middle,
        skillIds: [SkillRegistry.taunt.id],
      );
      final ally = createPlayerUnit(
        id: 'ally',
        hp: 200,
      );

      final engine = BattleEngine(
        playerUnits: [knight, ally],
        enemyUnits: [createEnemyUnit(id: 'enemy', hp: 500, speed: 1)],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'knight',
          type: ActionType.useSkill,
          skillId: SkillRegistry.taunt.id,
        ),
      );

      final swaps = eventsOfType<PositionSwapped>(result.events);
      expect(swaps, hasLength(1));
      expect(
        engine.state.units['knight']!.position,
        FormationPosition.front,
      );
      expect(
        engine.state.units['ally']!.position,
        FormationPosition.middle,
      );
    });

    test('Knight already at front emits no swap event', () {
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 30,
        hp: 200,
        currentCharges: 4,
        skillIds: [SkillRegistry.taunt.id],
      );
      final ally = createPlayerUnit(
        id: 'ally',
        hp: 200,
        position: FormationPosition.back,
      );

      final engine = BattleEngine(
        playerUnits: [knight, ally],
        enemyUnits: [createEnemyUnit(id: 'enemy', hp: 500, speed: 1)],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'knight',
          type: ActionType.useSkill,
          skillId: SkillRegistry.taunt.id,
        ),
      );

      expect(eventsOfType<PositionSwapped>(result.events), isEmpty);
      expect(
        engine.state.units['knight']!.position,
        FormationPosition.front,
      );
      expect(
        engine.state.units['ally']!.position,
        FormationPosition.back,
      );
    });

    test('lone Knight (only alive ally) emits no swap event', () {
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 30,
        hp: 200,
        currentCharges: 4,
        skillIds: [SkillRegistry.taunt.id],
      );

      final engine = BattleEngine(
        playerUnits: [knight],
        enemyUnits: [createEnemyUnit(id: 'enemy', hp: 500, speed: 1)],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'knight',
          type: ActionType.useSkill,
          skillId: SkillRegistry.taunt.id,
        ),
      );

      expect(eventsOfType<PositionSwapped>(result.events), isEmpty);
      expect(
        engine.state.units['knight']!.position,
        FormationPosition.front,
      );
    });

    test('melee enemy targets Knight after Taunt swap from the back', () {
      // a singleFrontOnly enemy must not ignore taunt when the Knight starts
      // at the back. The auto-swap moves the Knight to front so it gets hit.
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 30,
        hp: 200,
        armor: 10,
        currentCharges: 4,
        position: FormationPosition.back,
        skillIds: [SkillRegistry.taunt.id],
      );
      final ally = createPlayerUnit(
        id: 'ally',
        speed: 25,
        hp: 60,
        intelligence: 10,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        speed: 10,
        hp: 500,
        strength: 10,
      );

      final engine = BattleEngine(
        playerUnits: [knight, ally],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      expect(engine.state.activeUnit?.id, 'knight');

      engine.executePlayerAction(
        BattleAction(
          sourceId: 'knight',
          type: ActionType.useSkill,
          skillId: SkillRegistry.taunt.id,
        ),
      );

      expect(engine.state.activeUnit?.id, 'ally');
      final allyResult = engine.executePlayerAction(
        basicAttackActionById('ally', targetId: 'enemy'),
      );

      final enemyDamage = eventsOfType<DamageDealt>(
        allyResult.events,
      ).where((e) => e.attackerId == 'enemy').toList();
      expect(enemyDamage, isNotEmpty);
      for (final dmg in enemyDamage) {
        expect(
          dmg.targetId,
          'knight',
          reason: 'Melee enemy should hit the now-front Knight, not the ally',
        );
      }
    });
  });

  group('Mage Fireball', () {
    test('hits all enemies with 0.6x multiplier and independent rolls', () {
      final mage = createPlayerUnit(
        id: 'mage',
        speed: 20,
        hp: 200,
        strength: 5,
        intelligence: 20,
        currentCharges: 4,
        position: FormationPosition.back,
        skillIds: [SkillRegistry.fireball.id],
      );
      final enemy1 = createEnemyUnit(
        id: 'enemy1',
        hp: 500,
        strength: 3,
        intelligence: 0,
      );
      final enemy2 = createEnemyUnit(
        id: 'enemy2',
        speed: 4,
        hp: 500,
        strength: 3,
        intelligence: 0,
        position: FormationPosition.middle,
      );
      final enemy3 = createEnemyUnit(
        id: 'enemy3',
        speed: 3,
        hp: 500,
        strength: 3,
        intelligence: 0,
        position: FormationPosition.back,
      );

      final engine = BattleEngine(
        playerUnits: [mage],
        enemyUnits: [enemy1, enemy2, enemy3],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      expect(engine.state.activeUnit?.id, 'mage');

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'mage',
          type: ActionType.useSkill,
          skillId: SkillRegistry.fireball.id,
        ),
      );

      final skillUsed = eventsOfType<SkillUsed>(result.events);
      expect(
        skillUsed.any((e) => e.skillId == SkillRegistry.fireball.id),
        isTrue,
      );

      final mageDamage = eventsOfType<DamageDealt>(
        result.events,
      ).where((e) => e.attackerId == 'mage').toList();
      expect(mageDamage, hasLength(3));

      final targetedIds = mageDamage.map((e) => e.targetId).toSet();
      expect(targetedIds, containsAll(['enemy1', 'enemy2', 'enemy3']));

      for (final dmg in mageDamage) {
        expect(dmg.damageType, DamageType.magical);
      }

      final nonDodgedHits = mageDamage.where((e) => !e.wasDodged).toList();
      for (final hit in nonDodgedHits) {
        expect(hit.damage, greaterThan(0));
      }
    });

    test('fireball targets all enemies even at different positions', () {
      final mage = createPlayerUnit(
        id: 'mage',
        speed: 20,
        hp: 200,
        intelligence: 15,
        currentCharges: 4,
        skillIds: [SkillRegistry.fireball.id],
      );
      final frontEnemy = createEnemyUnit(
        id: 'e_front',
        hp: 500,
        speed: 3,
        strength: 1,
      );
      final backEnemy = createEnemyUnit(
        id: 'e_back',
        hp: 500,
        speed: 2,
        strength: 1,
        position: FormationPosition.back,
      );

      final engine = BattleEngine(
        playerUnits: [mage],
        enemyUnits: [frontEnemy, backEnemy],
        effectSystem: EffectSystem(),
        random: Random(99),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'mage',
          type: ActionType.useSkill,
          skillId: SkillRegistry.fireball.id,
        ),
      );

      final mageDamage = eventsOfType<DamageDealt>(
        result.events,
      ).where((e) => e.attackerId == 'mage').toList();
      expect(mageDamage, hasLength(2));

      final targets = mageDamage.map((e) => e.targetId).toSet();
      expect(targets, containsAll(['e_front', 'e_back']));
    });
  });

  group('Healer Healing Touch', () {
    test('heals damaged unit, capped at 50% of target maxHp', () {
      final healer = createPlayerUnit(
        id: 'healer',
        speed: 20,
        strength: 4,
        intelligence: 100,
        position: FormationPosition.back,
        skillIds: [SkillRegistry.healingTouch.id],
      );
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 15,
        hp: 500,
        armor: 10,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 20,
        speed: 15,
        aiStrategy: _SimpleAttackAI(),
      );

      final engine = BattleEngine(
        playerUnits: [knight, healer],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();

      expect(engine.state.activeUnit?.id, 'healer');
      engine.executePlayerAction(
        basicAttackActionById('healer', targetId: 'enemy'),
      );

      expect(engine.state.activeUnit?.id, 'knight');
      engine.executePlayerAction(
        basicAttackActionById('knight', targetId: 'enemy'),
      );

      final knightHpAfterRound1 = engine.state.units['knight']!.currentHp;
      final knightMaxHp = engine.state.units['knight']!.maxHp;
      expect(knightHpAfterRound1, lessThan(knightMaxHp));

      expect(engine.state.activeUnit?.id, 'healer');
      final healResult = engine.executePlayerAction(
        BattleAction(
          sourceId: 'healer',
          type: ActionType.useSkill,
          skillId: SkillRegistry.healingTouch.id,
          targetId: 'knight',
        ),
      );

      final healEvents = eventsOfType<HealingApplied>(healResult.events);
      expect(healEvents, isNotEmpty);

      final healEvent = healEvents.first;
      expect(healEvent.healerId, 'healer');
      expect(healEvent.targetId, 'knight');
      expect(healEvent.amount, greaterThan(0));

      final maxHealCap = (knightMaxHp * BattleConstants.healCapPercent).round();
      expect(
        healEvent.amount,
        lessThanOrEqualTo(maxHealCap),
        reason:
            'Heal must be capped at ${BattleConstants.healCapPercent * 100}%'
            ' of target maxHp ($maxHealCap)',
      );

      final knightHpAfterHeal = engine.state.units['knight']!.currentHp;
      expect(knightHpAfterHeal, greaterThan(knightHpAfterRound1));

      expect(knightHpAfterHeal, lessThanOrEqualTo(knightMaxHp));
    });

    test('heal does not overshoot maxHp', () {
      final healer = createPlayerUnit(
        id: 'healer',
        speed: 20,
        intelligence: 50,
        position: FormationPosition.back,
        skillIds: [SkillRegistry.healingTouch.id],
      );
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 15,
        hp: 200,
        armor: 50,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 5,
      );

      final engine =
          BattleEngine(
              playerUnits: [healer, knight],
              enemyUnits: [enemy],
              effectSystem: EffectSystem(),
              random: Random(42),
              skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
            )
            ..startBattle()
            ..executePlayerAction(
              basicAttackActionById('healer', targetId: 'enemy'),
            )
            ..executePlayerAction(
              basicAttackActionById('knight', targetId: 'enemy'),
            );

      final knightMaxHp = engine.state.units['knight']!.maxHp;
      final knightHpBefore = engine.state.units['knight']!.currentHp;
      final missingHp = knightMaxHp - knightHpBefore;

      if (missingHp > 0) {
        expect(engine.state.activeUnit?.id, 'healer');
        engine.executePlayerAction(
          BattleAction(
            sourceId: 'healer',
            type: ActionType.useSkill,
            skillId: SkillRegistry.healingTouch.id,
            targetId: 'knight',
          ),
        );

        final knightHpAfter = engine.state.units['knight']!.currentHp;
        expect(knightHpAfter, lessThanOrEqualTo(knightMaxHp));
      }
    });
  });

  group('Bard War Cry', () {
    test('all allies get war_cry buff with +20% damage', () {
      final bard = createPlayerUnit(
        id: 'bard',
        speed: 20,
        hp: 200,
        position: FormationPosition.middle,
        skillIds: [SkillRegistry.warCry.id],
      );
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 15,
        hp: 200,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
      );

      final engine = BattleEngine(
        playerUnits: [bard, knight],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      expect(engine.state.activeUnit?.id, 'bard');

      final warCryResult = engine.executePlayerAction(
        BattleAction(
          sourceId: 'bard',
          type: ActionType.useSkill,
          skillId: SkillRegistry.warCry.id,
        ),
      );

      final skillUsed = eventsOfType<SkillUsed>(warCryResult.events);
      expect(
        skillUsed.any((e) => e.skillId == SkillRegistry.warCry.id),
        isTrue,
      );

      final effectApplied = eventsOfType<EffectApplied>(warCryResult.events);
      final warCryEffects = effectApplied
          .where((e) => e.effectId == EffectRegistry.warCryId)
          .toList();
      expect(warCryEffects, hasLength(2));

      final warCryTargets = warCryEffects.map((e) => e.targetId).toSet();
      expect(warCryTargets, containsAll(['bard', 'knight']));

      final bardUnit = engine.state.units['bard']!;
      final knightUnit = engine.state.units['knight']!;
      expect(
        bardUnit.activeEffects.any(
          (e) =>
              e.id == EffectRegistry.warCryId &&
              e.magnitude == BattleConstants.warCryDamageBonus,
        ),
        isTrue,
      );
      expect(
        knightUnit.activeEffects.any(
          (e) =>
              e.id == EffectRegistry.warCryId &&
              e.magnitude == BattleConstants.warCryDamageBonus,
        ),
        isTrue,
      );
    });

    test('War Cry buff increases damage in subsequent attack', () {
      BattleEngine createBaseEngine() {
        _idCounter = 0;
        final knight = createPlayerUnit(
          id: 'knight',
          speed: 20,
          hp: 500,
        );
        final enemy = createEnemyUnit(
          id: 'enemy',
          hp: 500,
          strength: 3,
          intelligence: 0,
        );
        return BattleEngine(
          playerUnits: [knight],
          enemyUnits: [enemy],
          effectSystem: EffectSystem(),
          random: Random(100),
          skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
        );
      }

      final engineNoWarCry = createBaseEngine()..startBattle();
      final resultNoWarCry = engineNoWarCry.executePlayerAction(
        basicAttackActionById('knight', targetId: 'enemy'),
      );
      final damageNoWarCry = eventsOfType<DamageDealt>(
        resultNoWarCry.events,
      ).where((e) => e.attackerId == 'knight').first;

      _idCounter = 0;
      final knightBuffed = createPlayerUnit(
        id: 'knight',
        speed: 20,
        hp: 500,
      );

      final buffedKnight = knightBuffed.copyWith(
        activeEffects: [
          ActiveEffect(
            id: EffectRegistry.warCryId,
            sourceSkillId: SkillRegistry.warCry.id,
            sourceUnitId: 'bard',
            category: EffectCategory.buff,
            modType: ModifierType.percent,
            magnitude: BattleConstants.warCryDamageBonus,
            remainingTurns: BattleConstants.warCryDuration,
            stackBehavior: StackBehavior.refreshDuration,
            isDispellable: true,
            statTarget: StatType.strength,
          ),
        ],
      );
      final enemy2 = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
        intelligence: 0,
      );
      final engineWarCry = BattleEngine(
        playerUnits: [buffedKnight],
        enemyUnits: [enemy2],
        effectSystem: EffectSystem(),
        random: Random(100),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      final resultWarCry = engineWarCry.executePlayerAction(
        basicAttackActionById('knight', targetId: 'enemy'),
      );
      final damageWarCry = eventsOfType<DamageDealt>(
        resultWarCry.events,
      ).where((e) => e.attackerId == 'knight').first;

      if (!damageNoWarCry.wasDodged && !damageWarCry.wasDodged) {
        expect(
          damageWarCry.damage,
          greaterThan(damageNoWarCry.damage),
          reason: 'War Cry +20% should increase damage output',
        );
      }
    });
  });

  group('Charge tracking', () {
    test('skill deducts charges on use', () {
      final fireballCost = SkillRegistry.fireball.chargeCost;
      final mage = createPlayerUnit(
        id: 'mage',
        speed: 20,
        hp: 500,
        intelligence: 10,
        currentCharges: 5,
        skillIds: [SkillRegistry.fireball.id],
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
      );

      final engine =
          BattleEngine(
              playerUnits: [mage],
              enemyUnits: [enemy],
              effectSystem: EffectSystem(),
              random: Random(42),
              skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
            )
            ..startBattle()
            ..executePlayerAction(
              BattleAction(
                sourceId: 'mage',
                type: ActionType.useSkill,
                skillId: SkillRegistry.fireball.id,
              ),
            );

      final mageUnit = engine.state.units['mage']!;
      // 5 + 1 turn start - fireballCost + 1 post-cast + 1 next turn start.
      final expectedCharges = 5 + 1 - fireballCost + 1 + 1;
      expect(mageUnit.currentCharges, expectedCharges);
    });

    test('basic attack grants +1 charge', () {
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 20,
        hp: 500,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
      );

      final engine =
          BattleEngine(
              playerUnits: [knight],
              enemyUnits: [enemy],
              effectSystem: EffectSystem(),
              random: Random(42),
              skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
            )
            ..startBattle()
            ..executePlayerAction(
              basicAttackActionById('knight', targetId: 'enemy'),
            );

      final knightUnit = engine.state.units['knight']!;
      // 2 + 1 turn start + 1 basic attack + 1 next turn start = 5.
      expect(knightUnit.currentCharges, 5);
    });

    test('charges accumulate enabling expensive skills', () {
      final fireballCost = SkillRegistry.fireball.chargeCost;
      final mage = createPlayerUnit(
        id: 'mage',
        speed: 20,
        hp: 500,
        intelligence: 10,
        currentCharges: 0,
        skillIds: [SkillRegistry.fireball.id],
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
      );

      final engine =
          BattleEngine(
              playerUnits: [mage],
              enemyUnits: [enemy],
              effectSystem: EffectSystem(),
              random: Random(42),
              skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
            )
            ..startBattle()
            ..executePlayerAction(
              basicAttackActionById('mage', targetId: 'enemy'),
            );
      expect(engine.state.units['mage']!.currentCharges, 3);

      expect(engine.state.activeUnit?.id, 'mage');
      engine.executePlayerAction(
        basicAttackActionById('mage', targetId: 'enemy'),
      );
      expect(engine.state.units['mage']!.currentCharges, 5);

      expect(engine.state.activeUnit?.id, 'mage');
      final castResult = engine.executePlayerAction(
        BattleAction(
          sourceId: 'mage',
          type: ActionType.useSkill,
          skillId: SkillRegistry.fireball.id,
        ),
      );

      final skillUsed = eventsOfType<SkillUsed>(castResult.events);
      expect(
        skillUsed.any((e) => e.skillId == SkillRegistry.fireball.id),
        isTrue,
        reason: 'Mage should cast Fireball after accumulating enough charges',
      );
      final expectedChargesAfterCast = 5 - fireballCost + 1 + 1;
      expect(
        engine.state.units['mage']!.currentCharges,
        expectedChargesAfterCast,
      );
    });
  });

  group('War Cry expiry', () {
    test('war_cry buff expires after 2 turn-start ticks', () {
      final bard = createPlayerUnit(
        id: 'bard',
        speed: 20,
        hp: 500,
        skillIds: [SkillRegistry.warCry.id],
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
      );

      final engine =
          BattleEngine(
              playerUnits: [bard],
              enemyUnits: [enemy],
              effectSystem: EffectSystem(),
              random: Random(42),
              skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
            )
            ..startBattle()
            ..executePlayerAction(
              BattleAction(
                sourceId: 'bard',
                type: ActionType.useSkill,
                skillId: SkillRegistry.warCry.id,
              ),
            );

      var bardUnit = engine.state.units['bard']!;
      final warCryEffect = bardUnit.activeEffects
          .where((e) => e.id == EffectRegistry.warCryId)
          .firstOrNull;
      expect(warCryEffect, isNotNull);
      expect(
        warCryEffect!.remainingTurns,
        BattleConstants.warCryDuration - 1,
        reason:
            'War Cry should have 1 round remaining after first turn-start tick',
      );

      expect(engine.state.activeUnit?.id, 'bard');
      final round2Result = engine.executePlayerAction(
        basicAttackActionById('bard', targetId: 'enemy'),
      );

      final expired = eventsOfType<EffectExpired>(round2Result.events);
      expect(
        expired.any(
          (e) => e.unitId == 'bard' && e.effectId == EffectRegistry.warCryId,
        ),
        isTrue,
        reason: 'War Cry should expire after 2 turn-start ticks',
      );

      bardUnit = engine.state.units['bard']!;
      expect(
        bardUnit.activeEffects.any((e) => e.id == EffectRegistry.warCryId),
        isFalse,
        reason: 'War Cry buff should be removed after expiry',
      );
    });
  });

  group('Taunt ends when Knight dies', () {
    test('taunt effect is removed when the taunting unit is killed', () {
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 30,
        hp: 1,
        strength: 5,
        skillIds: [SkillRegistry.taunt.id],
      );
      final mage = createPlayerUnit(
        id: 'mage',
        speed: 25,
        hp: 200,
        intelligence: 15,
        position: FormationPosition.middle,
      );
      final enemy1 = createEnemyUnit(
        id: 'enemy1',
        speed: 20,
        hp: 500,
        strength: 50,
      );
      final enemy2 = createEnemyUnit(
        id: 'enemy2',
        speed: 15,
        hp: 500,
        position: FormationPosition.middle,
      );

      final engine = BattleEngine(
        playerUnits: [knight, mage],
        enemyUnits: [enemy1, enemy2],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      expect(engine.state.activeUnit?.id, 'knight');

      engine.executePlayerAction(
        BattleAction(
          sourceId: 'knight',
          type: ActionType.useSkill,
          skillId: SkillRegistry.taunt.id,
        ),
      );

      expect(engine.state.activeUnit?.id, 'mage');
      final mageResult = engine.executePlayerAction(
        basicAttackActionById('mage', targetId: 'enemy1'),
      );

      final unitDefeated = eventsOfType<UnitDefeated>(mageResult.events);
      expect(unitDefeated.any((e) => e.unitId == 'knight'), isTrue);

      final enemy1Damage = eventsOfType<DamageDealt>(
        mageResult.events,
      ).where((e) => e.attackerId == 'enemy1').toList();
      if (enemy1Damage.isNotEmpty) {
        expect(enemy1Damage.first.targetId, 'knight');
      }

      final enemy2Damage = eventsOfType<DamageDealt>(
        mageResult.events,
      ).where((e) => e.attackerId == 'enemy2').toList();
      if (enemy2Damage.isNotEmpty) {
        expect(
          enemy2Damage.first.targetId,
          'mage',
          reason: 'After Knight dies, taunt should not force targeting',
        );
      }
    });
  });

  group('Full 3v3 integration with mixed skills', () {
    test('deterministic 3v3 battle with taunt, fireball, and war cry', () {
      // Player team: Knight (front), Mage (middle), Bard (back).
      // Give each unit enough starting charges for their round-1 skill.
      final knight = createPlayerUnit(
        id: 'knight',
        name: 'Knight',
        speed: 12,
        hp: 150,
        strength: 12,
        armor: 10,
        currentCharges: 4,
        skillIds: [SkillRegistry.taunt.id],
      );
      final mage = createPlayerUnit(
        id: 'mage',
        name: 'Mage',
        speed: 15,
        hp: 80,
        strength: 5,
        intelligence: 18,
        currentCharges: 4,
        position: FormationPosition.middle,
        skillIds: [SkillRegistry.fireball.id],
      );
      final bard = createPlayerUnit(
        id: 'bard',
        name: 'Bard',
        hp: 90,
        strength: 8,
        currentCharges: 3,
        position: FormationPosition.back,
        skillIds: [SkillRegistry.warCry.id],
      );

      final eFront = createEnemyUnit(
        id: 'e_front',
        name: 'Goblin',
        speed: 8,
        hp: 200,
        strength: 10,
        armor: 5,
      );
      final eMiddle = createEnemyUnit(
        id: 'e_middle',
        name: 'Orc',
        speed: 6,
        hp: 200,
        position: FormationPosition.middle,
      );
      final eBack = createEnemyUnit(
        id: 'e_back',
        name: 'Shaman',
        speed: 7,
        hp: 200,
        strength: 6,
        intelligence: 10,
        position: FormationPosition.back,
      );

      final engine = BattleEngine(
        playerUnits: [knight, mage, bard],
        enemyUnits: [eFront, eMiddle, eBack],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      );

      final allEvents = <BattleEvent>[];
      var result = engine.startBattle();
      allEvents.addAll(result.events);

      expect(engine.state.activeUnit?.id, 'mage');
      result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'mage',
          type: ActionType.useSkill,
          skillId: SkillRegistry.fireball.id,
        ),
      );
      allEvents.addAll(result.events);

      if (!result.battleEnded &&
          engine.state.phase == BattlePhase.awaitingAction) {
        expect(engine.state.activeUnit?.id, 'knight');
        result = engine.executePlayerAction(
          BattleAction(
            sourceId: 'knight',
            type: ActionType.useSkill,
            skillId: SkillRegistry.taunt.id,
          ),
        );
        allEvents.addAll(result.events);
      }

      if (!result.battleEnded &&
          engine.state.phase == BattlePhase.awaitingAction) {
        expect(engine.state.activeUnit?.id, 'bard');
        result = engine.executePlayerAction(
          BattleAction(
            sourceId: 'bard',
            type: ActionType.useSkill,
            skillId: SkillRegistry.warCry.id,
          ),
        );
        allEvents.addAll(result.events);
      }

      final round1Skills = eventsOfType<SkillUsed>(allEvents);
      expect(round1Skills.length, greaterThanOrEqualTo(3));
      expect(
        round1Skills.map((e) => e.skillId).toSet(),
        containsAll([
          SkillRegistry.fireball.id,
          SkillRegistry.taunt.id,
          SkillRegistry.warCry.id,
        ]),
      );

      var turns = 0;
      while (!result.battleEnded) {
        if (engine.state.phase == BattlePhase.awaitingAction) {
          final activeUnit = engine.state.activeUnit!;
          final enemies = engine.state.aliveEnemyUnits;
          if (enemies.isEmpty) break;

          result = engine.executePlayerAction(
            basicAttackActionById(activeUnit.id, targetId: enemies.first.id),
          );
          allEvents.addAll(result.events);
          turns++;
        }
        if (turns > 100) break;
      }

      expect(result.battleEnded, isTrue);
      expect(result.outcome, isNotNull);

      _idCounter = 0;
      final knight2 = createPlayerUnit(
        id: 'knight',
        name: 'Knight',
        speed: 12,
        hp: 150,
        strength: 12,
        armor: 10,
        currentCharges: 4,
        skillIds: [SkillRegistry.taunt.id],
      );
      final mage2 = createPlayerUnit(
        id: 'mage',
        name: 'Mage',
        speed: 15,
        hp: 80,
        strength: 5,
        intelligence: 18,
        currentCharges: 4,
        position: FormationPosition.middle,
        skillIds: [SkillRegistry.fireball.id],
      );
      final bard2 = createPlayerUnit(
        id: 'bard',
        name: 'Bard',
        hp: 90,
        strength: 8,
        currentCharges: 3,
        position: FormationPosition.back,
        skillIds: [SkillRegistry.warCry.id],
      );
      final eFront2 = createEnemyUnit(
        id: 'e_front',
        name: 'Goblin',
        speed: 8,
        hp: 200,
        strength: 10,
        armor: 5,
      );
      final eMiddle2 = createEnemyUnit(
        id: 'e_middle',
        name: 'Orc',
        speed: 6,
        hp: 200,
        position: FormationPosition.middle,
      );
      final eBack2 = createEnemyUnit(
        id: 'e_back',
        name: 'Shaman',
        speed: 7,
        hp: 200,
        strength: 6,
        intelligence: 10,
        position: FormationPosition.back,
      );

      final engine2 = BattleEngine(
        playerUnits: [knight2, mage2, bard2],
        enemyUnits: [eFront2, eMiddle2, eBack2],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      );

      final allEvents2 = <BattleEvent>[];
      var result2 = engine2.startBattle();
      allEvents2.addAll(result2.events);

      if (engine2.state.activeUnit?.id == 'mage') {
        result2 = engine2.executePlayerAction(
          BattleAction(
            sourceId: 'mage',
            type: ActionType.useSkill,
            skillId: SkillRegistry.fireball.id,
          ),
        );
        allEvents2.addAll(result2.events);
      }
      if (!result2.battleEnded &&
          engine2.state.phase == BattlePhase.awaitingAction &&
          engine2.state.activeUnit?.id == 'knight') {
        result2 = engine2.executePlayerAction(
          BattleAction(
            sourceId: 'knight',
            type: ActionType.useSkill,
            skillId: SkillRegistry.taunt.id,
          ),
        );
        allEvents2.addAll(result2.events);
      }
      if (!result2.battleEnded &&
          engine2.state.phase == BattlePhase.awaitingAction &&
          engine2.state.activeUnit?.id == 'bard') {
        result2 = engine2.executePlayerAction(
          BattleAction(
            sourceId: 'bard',
            type: ActionType.useSkill,
            skillId: SkillRegistry.warCry.id,
          ),
        );
        allEvents2.addAll(result2.events);
      }

      var turns2 = 0;
      while (!result2.battleEnded) {
        if (engine2.state.phase == BattlePhase.awaitingAction) {
          final activeUnit = engine2.state.activeUnit!;
          final enemies = engine2.state.aliveEnemyUnits;
          if (enemies.isEmpty) break;

          result2 = engine2.executePlayerAction(
            basicAttackActionById(activeUnit.id, targetId: enemies.first.id),
          );
          allEvents2.addAll(result2.events);
          turns2++;
        }
        if (turns2 > 100) break;
      }

      expect(allEvents.length, allEvents2.length);

      for (var i = 0; i < allEvents.length; i++) {
        expect(
          allEvents[i].runtimeType,
          allEvents2[i].runtimeType,
          reason:
              'Event $i type mismatch: '
              '${allEvents[i].runtimeType} vs ${allEvents2[i].runtimeType}',
        );

        if (allEvents[i] is DamageDealt && allEvents2[i] is DamageDealt) {
          final e1 = allEvents[i] as DamageDealt;
          final e2 = allEvents2[i] as DamageDealt;
          expect(
            e1.damage,
            e2.damage,
            reason: 'Damage mismatch at event $i',
          );
          expect(
            e1.isCritical,
            e2.isCritical,
            reason: 'Crit mismatch at event $i',
          );
          expect(
            e1.wasDodged,
            e2.wasDodged,
            reason: 'Dodge mismatch at event $i',
          );
        }
      }

      expect(result.outcome!.result, result2.outcome!.result);
    });
  });

  group('Knight Heavy Blow', () {
    test('deals 1.8x physical damage and consumes charge cost', () {
      final heavyBlowCost = SkillRegistry.heavyBlow.chargeCost;
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 20,
        hp: 200,
        strength: 20,
        currentCharges: 6,
        skillIds: [SkillRegistry.heavyBlow.id],
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
      );

      final engine = BattleEngine(
        playerUnits: [knight],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      expect(engine.state.activeUnit?.id, 'knight');

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'knight',
          type: ActionType.useSkill,
          skillId: SkillRegistry.heavyBlow.id,
          targetId: 'enemy',
        ),
      );

      final skillUsed = eventsOfType<SkillUsed>(result.events);
      expect(
        skillUsed.any((e) => e.skillId == SkillRegistry.heavyBlow.id),
        isTrue,
      );

      final damage = eventsOfType<DamageDealt>(
        result.events,
      ).where((e) => e.attackerId == 'knight').toList();
      expect(damage, isNotEmpty);
      expect(damage.first.damageType, DamageType.physical);

      final expectedCharges = 6 + 1 - heavyBlowCost + 1 + 1;
      expect(engine.state.units['knight']!.currentCharges, expectedCharges);
    });

    test('deals more damage than 1.0x basic attack', () {
      _idCounter = 0;
      final knightBasic = createPlayerUnit(
        id: 'knight',
        speed: 20,
        hp: 500,
        strength: 20,
      );
      final enemyBasic = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
      );
      final engineBasic = BattleEngine(
        playerUnits: [knightBasic],
        enemyUnits: [enemyBasic],
        effectSystem: EffectSystem(),
        random: Random(100),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      final resultBasic = engineBasic.executePlayerAction(
        basicAttackActionById('knight', targetId: 'enemy'),
      );
      final dmgBasic = eventsOfType<DamageDealt>(
        resultBasic.events,
      ).where((e) => e.attackerId == 'knight').first;

      _idCounter = 0;
      final knightHeavy = createPlayerUnit(
        id: 'knight',
        speed: 20,
        hp: 500,
        strength: 20,
        currentCharges: 6,
        skillIds: [SkillRegistry.heavyBlow.id],
      );
      final enemyHeavy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
      );
      final engineHeavy = BattleEngine(
        playerUnits: [knightHeavy],
        enemyUnits: [enemyHeavy],
        effectSystem: EffectSystem(),
        random: Random(100),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      final resultHeavy = engineHeavy.executePlayerAction(
        BattleAction(
          sourceId: 'knight',
          type: ActionType.useSkill,
          skillId: SkillRegistry.heavyBlow.id,
          targetId: 'enemy',
        ),
      );
      final dmgHeavy = eventsOfType<DamageDealt>(
        resultHeavy.events,
      ).where((e) => e.attackerId == 'knight').first;

      if (!dmgBasic.wasDodged && !dmgHeavy.wasDodged) {
        expect(
          dmgHeavy.damage,
          greaterThan(dmgBasic.damage),
          reason: 'Heavy Blow (1.8x) should deal more than basic attack (1.0x)',
        );
      }
    });
  });

  group('Mage Frost Spike', () {
    test('deals magic damage and applies speed debuff', () {
      final mage = createPlayerUnit(
        id: 'mage',
        speed: 20,
        hp: 200,
        intelligence: 15,
        currentCharges: 6,
        position: FormationPosition.back,
        skillIds: [SkillRegistry.frostSpike.id],
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        speed: 10,
        strength: 3,
      );

      final engine = BattleEngine(
        playerUnits: [mage],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      expect(engine.state.activeUnit?.id, 'mage');

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'mage',
          type: ActionType.useSkill,
          skillId: SkillRegistry.frostSpike.id,
          targetId: 'enemy',
        ),
      );

      final skillUsed = eventsOfType<SkillUsed>(result.events);
      expect(
        skillUsed.any((e) => e.skillId == SkillRegistry.frostSpike.id),
        isTrue,
      );

      final damage = eventsOfType<DamageDealt>(
        result.events,
      ).where((e) => e.attackerId == 'mage').toList();
      expect(damage, isNotEmpty);
      expect(damage.first.damageType, DamageType.magical);

      final effects = eventsOfType<EffectApplied>(result.events);
      expect(
        effects.any(
          (e) =>
              e.effectId == EffectRegistry.frostSpikeId &&
              e.targetId == 'enemy' &&
              e.category == EffectCategory.debuff &&
              e.deliveryMode == EffectDeliveryMode.onHit,
        ),
        isTrue,
      );

      final enemyUnit = engine.state.units['enemy']!;
      expect(
        enemyUnit.activeEffects.any(
          (e) =>
              e.id == EffectRegistry.frostSpikeId &&
              e.statTarget == StatType.speed &&
              e.magnitude == BattleConstants.frostSpikeSpeedDebuff,
        ),
        isTrue,
      );
    });
  });

  group('Healer Purify', () {
    test('removes debuff from ally and emits StatusRemoved', () {
      final healer = createPlayerUnit(
        id: 'healer',
        speed: 25,
        hp: 200,
        intelligence: 10,
        currentCharges: 6,
        position: FormationPosition.back,
        skillIds: [SkillRegistry.purify.id],
      );
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 15,
        hp: 200,
        armor: 10,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
      );

      final effectSystem = EffectSystem();

      final debuffedKnight = effectSystem.applyEffect(
        knight,
        ActiveEffect(
          id: EffectRegistry.frostSpikeId,
          sourceSkillId: SkillRegistry.frostSpike.id,
          sourceUnitId: 'enemy',
          category: EffectCategory.debuff,
          modType: ModifierType.percent,
          magnitude: -0.30,
          remainingTurns: 2,
          stackBehavior: StackBehavior.refreshDuration,
          isDispellable: true,
          statTarget: StatType.speed,
        ),
      );

      final engine = BattleEngine(
        playerUnits: [healer, debuffedKnight],
        enemyUnits: [enemy],
        effectSystem: effectSystem,
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      expect(engine.state.activeUnit?.id, 'healer');

      expect(
        engine.state.units['knight']!.activeEffects.any(
          (e) =>
              e.id == EffectRegistry.frostSpikeId &&
              e.category == EffectCategory.debuff,
        ),
        isTrue,
      );

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'healer',
          type: ActionType.useSkill,
          skillId: SkillRegistry.purify.id,
          targetId: 'knight',
        ),
      );

      final skillUsed = eventsOfType<SkillUsed>(result.events);
      expect(
        skillUsed.any((e) => e.skillId == SkillRegistry.purify.id),
        isTrue,
      );

      final removed = eventsOfType<StatusRemoved>(result.events);
      expect(removed, isNotEmpty);
      expect(removed.first.unitId, 'knight');
      expect(removed.first.removedEffectId, EffectRegistry.frostSpikeId);
      expect(removed.first.removedCategory, EffectCategory.debuff);

      final knightUnit = engine.state.units['knight']!;
      expect(
        knightUnit.activeEffects.any(
          (e) => e.id == EffectRegistry.frostSpikeId,
        ),
        isFalse,
      );
    });

    test('does nothing when ally has no debuffs', () {
      final healer = createPlayerUnit(
        id: 'healer',
        speed: 20,
        hp: 200,
        currentCharges: 6,
        position: FormationPosition.back,
        skillIds: [SkillRegistry.purify.id],
      );
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 15,
        hp: 200,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
      );

      final engine = BattleEngine(
        playerUnits: [healer, knight],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      expect(engine.state.activeUnit?.id, 'healer');

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'healer',
          type: ActionType.useSkill,
          skillId: SkillRegistry.purify.id,
          targetId: 'knight',
        ),
      );

      final removed = eventsOfType<StatusRemoved>(result.events);
      expect(removed, isEmpty);
    });
  });

  group('Bard Discordant Note', () {
    test('applies -25% armor and -25% dodge debuff to enemy', () {
      final bard = createPlayerUnit(
        id: 'bard',
        speed: 20,
        hp: 200,
        currentCharges: 6,
        position: FormationPosition.middle,
        skillIds: [SkillRegistry.discordantNote.id],
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        armor: 20,
        strength: 3,
      );

      final engine = BattleEngine(
        playerUnits: [bard],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      expect(engine.state.activeUnit?.id, 'bard');

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'bard',
          type: ActionType.useSkill,
          skillId: SkillRegistry.discordantNote.id,
          targetId: 'enemy',
        ),
      );

      final effects = eventsOfType<EffectApplied>(result.events);
      expect(
        effects.any(
          (e) =>
              e.effectId == 'discordant_note_armor' &&
              e.targetId == 'enemy' &&
              e.category == EffectCategory.debuff,
        ),
        isTrue,
      );
      expect(
        effects.any(
          (e) =>
              e.effectId == 'discordant_note_dodge' &&
              e.targetId == 'enemy' &&
              e.category == EffectCategory.debuff,
        ),
        isTrue,
      );

      final enemyUnit = engine.state.units['enemy']!;
      expect(
        enemyUnit.activeEffects.any(
          (e) =>
              e.id == 'discordant_note_armor' &&
              e.statTarget == StatType.armor &&
              e.magnitude == BattleConstants.discordantNoteArmorDebuff,
        ),
        isTrue,
      );
      expect(
        enemyUnit.activeEffects.any(
          (e) =>
              e.id == 'discordant_note_dodge' &&
              e.statTarget == StatType.dodge &&
              e.magnitude == BattleConstants.discordantNoteDodgeDebuff,
        ),
        isTrue,
      );
    });
  });

  group('Knight Shield Wall', () {
    test('applies 50% DR and reduces incoming damage', () {
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 20,
        hp: 500,
        currentCharges: 9,
        skillIds: [SkillRegistry.shieldWall.id],
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 100,
        speed: 15,
      );

      final engine = BattleEngine(
        playerUnits: [knight],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      expect(engine.state.activeUnit?.id, 'knight');

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'knight',
          type: ActionType.useSkill,
          skillId: SkillRegistry.shieldWall.id,
        ),
      );

      final effects = eventsOfType<EffectApplied>(result.events);
      expect(
        effects.any(
          (e) =>
              e.effectId == EffectRegistry.shieldWallId &&
              e.targetId == 'knight' &&
              e.category == EffectCategory.buff,
        ),
        isTrue,
      );

      final enemyDamage = eventsOfType<DamageDealt>(
        result.events,
      ).where((e) => e.attackerId == 'enemy').toList();
      if (enemyDamage.isNotEmpty && !enemyDamage.first.wasDodged) {
        expect(
          enemyDamage.first.damage,
          lessThan(600),
          reason: 'Shield Wall should significantly reduce incoming damage',
        );
      }
    });

    test('Shield Wall expires after 3 rounds', () {
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 20,
        hp: 500,
        currentCharges: 9,
        skillIds: [SkillRegistry.shieldWall.id],
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
      );

      final engine =
          BattleEngine(
              playerUnits: [knight],
              enemyUnits: [enemy],
              effectSystem: EffectSystem(),
              random: Random(42),
              skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
            )
            ..startBattle()
            ..executePlayerAction(
              BattleAction(
                sourceId: 'knight',
                type: ActionType.useSkill,
                skillId: SkillRegistry.shieldWall.id,
              ),
            );

      final knightAfterR1 = engine.state.units['knight']!;
      expect(
        knightAfterR1.activeEffects.any(
          (e) => e.id == EffectRegistry.shieldWallId,
        ),
        isTrue,
        reason:
            'Shield Wall (3 round duration) should still be active '
            'after round 1',
      );

      engine.executePlayerAction(
        basicAttackActionById('knight', targetId: enemy.id),
      );

      final knightAfterR2 = engine.state.units['knight']!;
      expect(
        knightAfterR2.activeEffects.any(
          (e) => e.id == EffectRegistry.shieldWallId,
        ),
        isTrue,
        reason:
            'Shield Wall (3 round duration) should still be active '
            'after round 2',
      );

      engine.executePlayerAction(
        basicAttackActionById('knight', targetId: enemy.id),
      );

      final knightAfterR3 = engine.state.units['knight']!;
      expect(
        knightAfterR3.activeEffects.any(
          (e) => e.id == EffectRegistry.shieldWallId,
        ),
        isFalse,
        reason: 'Shield Wall (3 round duration) should expire after round 3',
      );
    });
  });

  group('Mage Arcane Surge', () {
    test('deals 2.0x magical damage from back position', () {
      final arcaneSurgeCost = SkillRegistry.arcaneSurge.chargeCost;
      final mage = createPlayerUnit(
        id: 'mage',
        speed: 20,
        hp: 200,
        intelligence: 20,
        currentCharges: 9,
        position: FormationPosition.back,
        skillIds: [SkillRegistry.arcaneSurge.id],
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
      );

      final engine = BattleEngine(
        playerUnits: [mage],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      expect(engine.state.activeUnit?.id, 'mage');

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'mage',
          type: ActionType.useSkill,
          skillId: SkillRegistry.arcaneSurge.id,
          targetId: 'enemy',
        ),
      );

      final skillUsed = eventsOfType<SkillUsed>(result.events);
      expect(
        skillUsed.any((e) => e.skillId == SkillRegistry.arcaneSurge.id),
        isTrue,
      );

      final damage = eventsOfType<DamageDealt>(
        result.events,
      ).where((e) => e.attackerId == 'mage').toList();
      expect(damage, isNotEmpty);
      expect(damage.first.damageType, DamageType.magical);

      final expectedCharges = (9 + 1 - arcaneSurgeCost + 1 + 1).clamp(
        0,
        BattleConstants.maxCharges,
      );
      expect(engine.state.units['mage']!.currentCharges, expectedCharges);
    });
  });

  group('Healer Come Closer', () {
    test(
      'pulls a backline enemy to the front, swapping with the front enemy',
      () {
        final healer = createPlayerUnit(
          id: 'healer',
          speed: 20,
          hp: 200,
          currentCharges: 9,
          position: FormationPosition.back,
          skillIds: [SkillRegistry.healerComeCloser.id],
        );
        final enemyFront = createEnemyUnit(
          id: 'enemy_front',
          hp: 500,
        );
        final enemyBack = createEnemyUnit(
          id: 'enemy_back',
          hp: 500,
          position: FormationPosition.back,
        );

        final engine = BattleEngine(
          playerUnits: [healer],
          enemyUnits: [enemyFront, enemyBack],
          effectSystem: EffectSystem(),
          random: Random(42),
          skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
        )..startBattle();
        expect(engine.state.activeUnit?.id, 'healer');

        final result = engine.executePlayerAction(
          BattleAction(
            sourceId: 'healer',
            type: ActionType.useSkill,
            skillId: SkillRegistry.healerComeCloser.id,
            targetId: 'enemy_back',
          ),
        );

        final swaps = eventsOfType<PositionSwapped>(result.events);
        expect(swaps, isNotEmpty);
        expect(
          swaps.any(
            (e) =>
                (e.unitId == 'enemy_back' && e.targetId == 'enemy_front') ||
                (e.unitId == 'enemy_front' && e.targetId == 'enemy_back'),
          ),
          isTrue,
        );

        expect(
          engine.state.units['enemy_back']!.position,
          FormationPosition.front,
        );
        expect(
          engine.state.units['enemy_front']!.position,
          FormationPosition.back,
        );
      },
    );
  });

  group('Monster Mana Siphon', () {
    test(
      'blocks both turn-start and post-action charge grants while active',
      () {
        final player = createPlayerUnit(
          id: 'player',
          speed: 5,
          hp: 500,
          currentCharges: 4,
        );
        final enemy = createEnemyUnit(
          id: 'enemy',
          speed: 20,
          hp: 500,
          aiStrategy: const _FixedSkillAI('monster_mana_siphon'),
          skillIds: ['monster_mana_siphon'],
          skillCooldownTurns: const {'monster_mana_siphon': 0},
        );

        final engine = BattleEngine(
          playerUnits: [player],
          enemyUnits: [enemy],
          effectSystem: EffectSystem(),
          random: Random(42),
          skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
        );
        final startResult = engine.startBattle();

        final siphonCast = eventsOfType<SkillUsed>(
          startResult.events,
        ).where((e) => e.skillId == 'monster_mana_siphon');
        expect(siphonCast, isNotEmpty);

        expect(
          engine.state.units['player']!.activeEffects.any(
            (e) => e.id == EffectRegistry.manaSiphonId,
          ),
          isTrue,
        );

        final chargesBeforeT1 = engine.state.units['player']!.currentCharges;
        final t1 = engine.executePlayerAction(
          basicAttackActionById('player', targetId: 'enemy'),
        );
        final t1ChargeChanges = eventsOfType<ChargesChanged>(
          t1.events,
        ).where((e) => e.unitId == 'player');
        expect(t1ChargeChanges, isEmpty);
        expect(
          engine.state.units['player']!.currentCharges,
          chargesBeforeT1,
          reason:
              'Mana-siphoned player should gain 0 charges from turn start AND '
              '0 charges from the basic attack',
        );
      },
    );

    test('player can still spend existing charges while siphoned', () {
      final mage = createPlayerUnit(
        id: 'mage',
        speed: 5,
        hp: 500,
        intelligence: 10,
        currentCharges: 9,
        skillIds: [SkillRegistry.fireball.id],
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        speed: 20,
        hp: 500,
        aiStrategy: const _FixedSkillAI('monster_mana_siphon'),
        skillIds: ['monster_mana_siphon'],
        skillCooldownTurns: const {'monster_mana_siphon': 0},
      );

      final engine = BattleEngine(
        playerUnits: [mage],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();

      expect(
        engine.state.units['mage']!.activeEffects.any(
          (e) => e.id == EffectRegistry.manaSiphonId,
        ),
        isTrue,
      );

      final fireballCost = SkillRegistry.fireball.chargeCost;
      final chargesBefore = engine.state.units['mage']!.currentCharges;
      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'mage',
          type: ActionType.useSkill,
          skillId: SkillRegistry.fireball.id,
        ),
      );

      expect(
        eventsOfType<SkillUsed>(
          result.events,
        ).any((e) => e.skillId == SkillRegistry.fireball.id),
        isTrue,
      );
      expect(
        engine.state.units['mage']!.currentCharges,
        chargesBefore - fireballCost,
      );
    });
  });

  group('Bard Rallying Anthem', () {
    test('applies +25% speed buff to all allies', () {
      final bard = createPlayerUnit(
        id: 'bard',
        speed: 20,
        hp: 200,
        currentCharges: 9,
        position: FormationPosition.back,
        skillIds: [SkillRegistry.rallyingAnthem.id],
      );
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 15,
        hp: 200,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
      );

      final engine = BattleEngine(
        playerUnits: [bard, knight],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();
      expect(engine.state.activeUnit?.id, 'bard');

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'bard',
          type: ActionType.useSkill,
          skillId: SkillRegistry.rallyingAnthem.id,
        ),
      );

      final effects = eventsOfType<EffectApplied>(result.events);
      final anthemEffects = effects
          .where((e) => e.effectId == EffectRegistry.rallyingAnthemId)
          .toList();
      expect(anthemEffects, hasLength(2));

      final targets = anthemEffects.map((e) => e.targetId).toSet();
      expect(targets, containsAll(['bard', 'knight']));

      for (final unitId in ['bard', 'knight']) {
        final unit = engine.state.units[unitId]!;
        expect(
          unit.activeEffects.any(
            (e) =>
                e.id == EffectRegistry.rallyingAnthemId &&
                e.statTarget == StatType.speed &&
                e.magnitude == BattleConstants.rallyingAnthemSpeedBuff,
          ),
          isTrue,
          reason: '$unitId should have rallying_anthem speed buff',
        );
      }
    });
  });

  group('Cross-skill interactions', () {
    test('Purify removes Discordant Note debuff', () {
      final healer = createPlayerUnit(
        id: 'healer',
        speed: 25,
        hp: 200,
        currentCharges: 6,
        position: FormationPosition.back,
        skillIds: [SkillRegistry.purify.id],
      );
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 15,
        hp: 200,
        armor: 20,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 3,
      );

      final effectSystem = EffectSystem();

      final debuffedKnight = effectSystem.applyEffect(
        knight,
        ActiveEffect(
          id: 'discordant_note',
          sourceSkillId: SkillRegistry.discordantNote.id,
          sourceUnitId: 'enemy_bard',
          category: EffectCategory.debuff,
          modType: ModifierType.percent,
          magnitude: -0.30,
          remainingTurns: 2,
          stackBehavior: StackBehavior.refreshDuration,
          isDispellable: true,
          statTarget: StatType.armor,
        ),
      );

      final engine = BattleEngine(
        playerUnits: [healer, debuffedKnight],
        enemyUnits: [enemy],
        effectSystem: effectSystem,
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();

      expect(
        engine.state.units['knight']!.activeEffects.any(
          (e) => e.id == 'discordant_note',
        ),
        isTrue,
      );

      final result = engine.executePlayerAction(
        BattleAction(
          sourceId: 'healer',
          type: ActionType.useSkill,
          skillId: SkillRegistry.purify.id,
          targetId: 'knight',
        ),
      );

      final removed = eventsOfType<StatusRemoved>(result.events);
      expect(removed, isNotEmpty);
      expect(removed.first.removedEffectId, 'discordant_note');

      expect(
        engine.state.units['knight']!.activeEffects.any(
          (e) => e.id == 'discordant_note',
        ),
        isFalse,
      );
    });

    test('multiple DR buffs stack but cap at 75%', () {
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 20,
        hp: 500,
        currentCharges: 10,
        skillIds: [SkillRegistry.shieldWall.id],
      );
      createEnemyUnit(
        id: 'enemy',
        hp: 500,
        strength: 100,
      );

      final effectSystem = EffectSystem();

      var buffedKnight = effectSystem.applyEffect(
        knight,
        ActiveEffect(
          id: EffectRegistry.shieldWallId,
          sourceSkillId: SkillRegistry.shieldWall.id,
          sourceUnitId: 'knight',
          category: EffectCategory.buff,
          modType: ModifierType.percent,
          magnitude: 0.50,
          remainingTurns: 1,
          stackBehavior: StackBehavior.refreshDuration,
          isDispellable: true,
          statTarget: StatType.damageReduction,
        ),
      );
      buffedKnight = effectSystem.applyEffect(
        buffedKnight,
        const ActiveEffect(
          id: 'extra_dr_buff',
          sourceSkillId: 'test_dr_skill',
          sourceUnitId: 'ally',
          category: EffectCategory.buff,
          modType: ModifierType.percent,
          magnitude: 0.40,
          remainingTurns: 2,
          stackBehavior: StackBehavior.refreshDuration,
          isDispellable: true,
          statTarget: StatType.damageReduction,
        ),
      );

      final drPercent = effectSystem.getDamageReductionPercent(buffedKnight);
      expect(
        drPercent,
        closeTo(BattleConstants.maxDamageReductionPercent, 0.001),
        reason: 'Stacked DR (50% + 40% = 90%) should cap at 75%',
      );
    });

    test('Frost Spike speed debuff changes turn order next round', () {
      final mage = createPlayerUnit(
        id: 'mage',
        speed: 20,
        hp: 500,
        intelligence: 15,
        currentCharges: 6,
        position: FormationPosition.back,
        skillIds: [SkillRegistry.frostSpike.id],
      );
      final enemy1 = createEnemyUnit(
        id: 'enemy1',
        hp: 500,
        strength: 3,
        speed: 10,
      );
      final enemy2 = createEnemyUnit(
        id: 'enemy2',
        hp: 500,
        strength: 3,
        speed: 10,
        position: FormationPosition.middle,
      );

      final engine =
          BattleEngine(
              playerUnits: [mage],
              enemyUnits: [enemy1, enemy2],
              effectSystem: EffectSystem(),
              random: Random(42),
              skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
            )
            ..startBattle()
            ..executePlayerAction(
              BattleAction(
                sourceId: 'mage',
                type: ActionType.useSkill,
                skillId: SkillRegistry.frostSpike.id,
                targetId: 'enemy1',
              ),
            );

      final enemy1Ticks = engine.state.units['enemy1']!.ticksRemaining;
      final enemy2Ticks = engine.state.units['enemy2']!.ticksRemaining;

      expect(
        enemy2Ticks,
        lessThan(enemy1Ticks),
        reason:
            'enemy2 (no debuff) should have fewer ticks remaining than '
            'enemy1 (speed debuffed), meaning enemy2 acts sooner',
      );
    });

    test('enemy monster cooldown blocks immediate repeat casts', () {
      final player = createPlayerUnit(
        id: 'player',
        hp: 500,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        speed: 20,
        hp: 500,
        aiStrategy: const _FixedSkillAI('monster_rending_claw'),
        skillIds: ['monster_rending_claw'],
        skillCooldownTurns: const {'monster_rending_claw': 0},
      );

      final engine = BattleEngine(
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      );

      final startResult = engine.startBattle();
      final openingSkills = eventsOfType<SkillUsed>(
        startResult.events,
      ).where((event) => event.skillId == 'monster_rending_claw');
      expect(openingSkills, isNotEmpty);
      expect(
        engine.state.units['enemy']!.skillCooldownTurns['monster_rending_claw'],
        2,
      );

      final followUpResult = engine.executePlayerAction(
        basicAttackActionById('player', targetId: 'enemy'),
      );

      final enemyTurnStarts = eventsOfType<TurnStarted>(
        followUpResult.events,
      ).where((event) => event.unitId == 'enemy');
      final guardBreakerCasts = eventsOfType<SkillUsed>(
        followUpResult.events,
      ).where((event) => event.skillId == 'monster_rending_claw');

      expect(enemyTurnStarts.length, 1);
      expect(guardBreakerCasts.length, 0);
      expect(
        engine.state.units['enemy']!.skillCooldownTurns['monster_rending_claw'],
        1,
      );
    });
  });
}
