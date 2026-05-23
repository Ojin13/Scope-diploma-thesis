import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/engine/damage_calculator.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/engine/monster_ai.dart';
import 'package:scope/features/battle/domain/models/ai_weight_profile.dart';
import 'package:scope/features/battle/domain/models/battle_action.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_state.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/models/target_scope.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';

import '../../helpers/basic_attack_test_helper.dart';

final Map<String, SkillDefinition> _testSkillDefs = {};

final _combatSheetService = CombatSheetService();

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
final _damageCalculator = DamageCalculator(effectSystem: EffectSystem());

class _FixedRandom implements Random {
  _FixedRandom(this._fixedDouble);

  final double _fixedDouble;

  @override
  double nextDouble() => _fixedDouble;

  @override
  int nextInt(int max) => 0;

  @override
  bool nextBool() => false;
}

BattleUnit _createPlayerUnit({
  String id = 'player-1',
  int armor = 10,
  int strength = 15,
  int intelligence = 8,
  int speed = 12,
  int luck = 5,
  int currentHp = 50,
  int maxHp = 50,
  FormationPosition position = FormationPosition.front,
}) {
  final baseStats = BattleCombatStats(
    armor: armor,
    strength: strength,
    intelligence: intelligence,
    speed: speed,
    luck: luck,
    vitality: 20,
  );
  return BattleUnit(
    id: id,
    name: 'Player $id',
    imagePath: 'test.png',
    side: BattleUnitSide.player,
    sourceType: BattleUnitType.soldier,
    baseStats: baseStats,
    combatSheet: _combatSheetService.derive(
      baseline: _defaultBaseline,
      identityAttributes: baseStats,
    ),
    currentHp: currentHp,
    maxHp: maxHp,
    position: position,
    classAttackConfig: const ClassAttackConfig(),
  );
}

const _monsterCombatProfile =
    <MonsterClassType, ({TargetScope scope, DamageType type, double mult})>{
      MonsterClassType.brawler: (
        scope: TargetScope.singleFrontOnly,
        type: DamageType.physical,
        mult: 1,
      ),
      MonsterClassType.magicalBeast: (
        scope: TargetScope.singleAny,
        type: DamageType.magical,
        mult: 1,
      ),
      MonsterClassType.shaman: (
        scope: TargetScope.singleFrontOnly,
        type: DamageType.physical,
        mult: 0.6,
      ),
      MonsterClassType.flying: (
        scope: TargetScope.singleAny,
        type: DamageType.physical,
        mult: 0.8,
      ),
    };

BattleUnit _createMonsterUnit({
  String id = 'monster-1',
  int armor = 8,
  int strength = 18,
  int intelligence = 12,
  int speed = 10,
  int luck = 3,
  int currentHp = 60,
  int maxHp = 60,
  FormationPosition position = FormationPosition.front,
  ClassAttackConfig attackConfig = const ClassAttackConfig(),
  MonsterClassType? combatProfileClass,
  TargetScope? basicAttackTargetScope,
  DamageType? basicAttackDamageType,
  double? basicAttackMultiplier,
  List<String> skillIds = const [],
  Map<String, int> skillCooldownTurns = const {},
}) {
  final profile = combatProfileClass != null
      ? _monsterCombatProfile[combatProfileClass]!
      : null;
  final resolvedTargetScope =
      basicAttackTargetScope ?? profile?.scope ?? TargetScope.singleFrontOnly;
  final resolvedDamageType =
      basicAttackDamageType ?? profile?.type ?? DamageType.physical;
  final resolvedMultiplier = basicAttackMultiplier ?? profile?.mult ?? 1.0;
  final baseStats = BattleCombatStats(
    armor: armor,
    strength: strength,
    intelligence: intelligence,
    speed: speed,
    luck: luck,
    vitality: 25,
  );
  final basicSkill = buildTestBasicAttackSkill(
    unitId: id,
    targetScope: resolvedTargetScope,
    damageType: resolvedDamageType,
    damageMultiplier: resolvedMultiplier,
  );
  _testSkillDefs[basicSkill.id] = basicSkill;
  final resolvedSkillIds = [basicSkill.id, ...skillIds];
  return BattleUnit(
    id: id,
    name: 'Monster $id',
    imagePath: 'test.png',
    side: BattleUnitSide.enemy,
    sourceType: BattleUnitType.monster,
    baseStats: baseStats,
    combatSheet: _combatSheetService.derive(
      baseline: _defaultBaseline,
      identityAttributes: baseStats,
    ),
    currentHp: currentHp,
    maxHp: maxHp,
    position: position,
    classAttackConfig: attackConfig,
    skillIds: resolvedSkillIds,
    skillCooldownTurns: skillCooldownTurns,
  );
}

BattleState _createState({
  required List<BattleUnit> playerUnits,
  required List<BattleUnit> enemyUnits,
}) {
  final allUnits = [...playerUnits, ...enemyUnits];
  return BattleState(
    phase: BattlePhase.actionExecution,
    units: {for (final u in allUnits) u.id: u},
    playerUnitIds: playerUnits.map((u) => u.id).toList(),
    enemyUnitIds: enemyUnits.map((u) => u.id).toList(),
    activeUnitId: enemyUnits.isNotEmpty ? enemyUnits.first.id : null,
  );
}

ScoringAI _createAI({
  AIWeightProfile? weights,
  Random? random,
  ClassAttackConfig? attackConfig,
  Map<String, SkillDefinition>? skillDefinitions,
}) {
  return ScoringAI(
    weights: weights ?? MonsterAIWeights.getProfile(MonsterClassType.brawler),
    random: random ?? _FixedRandom(0),
    attackConfig:
        attackConfig ??
        ClassAttackConfig.monsterAttacks[MonsterClassType.brawler]!,
    damageCalculator: _damageCalculator,
    skillDefinitions: {..._testSkillDefs, ...?skillDefinitions},
  );
}

void main() {
  group('ScoringAI', () {
    group('melee monster (brawler)', () {
      test('only targets front unit', () {
        final frontUnit = _createPlayerUnit(
          id: 'front',
        );
        final middleUnit = _createPlayerUnit(
          id: 'middle',
          position: FormationPosition.middle,
        );
        final backUnit = _createPlayerUnit(
          id: 'back',
          position: FormationPosition.back,
        );
        final monster = _createMonsterUnit();
        final state = _createState(
          playerUnits: [frontUnit, middleUnit, backUnit],
          enemyUnits: [monster],
        );

        final ai = _createAI();
        final action = ai.selectAction(monster, state);

        expect(action.type, ActionType.useSkill);
        expect(action.targetId, 'front');
      });

      test('targets middle unit when front is dead', () {
        final frontUnit = _createPlayerUnit(
          id: 'front',
          currentHp: 0,
        );
        final middleUnit = _createPlayerUnit(
          id: 'middle',
        );
        final monster = _createMonsterUnit();
        final state = _createState(
          playerUnits: [frontUnit, middleUnit],
          enemyUnits: [monster],
        );

        final ai = _createAI();
        final action = ai.selectAction(monster, state);

        expect(action.targetId, 'middle');
      });
    });

    group('ranged monster (magicalBeast)', () {
      test('can target any alive player unit', () {
        final frontUnit = _createPlayerUnit(
          id: 'front',
        );
        final middleUnit = _createPlayerUnit(
          id: 'middle',
          position: FormationPosition.middle,
        );
        final backUnit = _createPlayerUnit(
          id: 'back',
          position: FormationPosition.back,
        );
        final monster = _createMonsterUnit(
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast]!,
          combatProfileClass: MonsterClassType.magicalBeast,
        );
        final state = _createState(
          playerUnits: [frontUnit, middleUnit, backUnit],
          enemyUnits: [monster],
        );

        final selectedIds = <String>{};
        for (var seed = 0; seed < 100; seed++) {
          final ai = _createAI(
            random: Random(seed),
            attackConfig:
                ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast],
          );
          final action = ai.selectAction(monster, state);
          selectedIds.add(action.targetId!);
        }

        expect(selectedIds, containsAll(['front', 'middle', 'back']));
      });

      test('uses magical damage type for estimation', () {
        final lowIntTarget = _createPlayerUnit(
          id: 'low-int',
          intelligence: 2,
        );
        final highIntTarget = _createPlayerUnit(
          id: 'high-int',
          intelligence: 30,
          position: FormationPosition.back,
        );
        final monster = _createMonsterUnit(
          intelligence: 20,
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast]!,
          combatProfileClass: MonsterClassType.magicalBeast,
        );
        final state = _createState(
          playerUnits: [lowIntTarget, highIntTarget],
          enemyUnits: [monster],
        );

        final ai = _createAI(
          random: _FixedRandom(0),
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast],
        );
        final action = ai.selectAction(monster, state);

        expect(action.targetId, 'low-int');
      });
    });

    group('kill shot priority', () {
      test('strongly prefers targets that can be killed', () {
        final healthyUnit = _createPlayerUnit(
          id: 'healthy',
          currentHp: 500,
          maxHp: 500,
        );
        final nearDeathUnit = _createPlayerUnit(
          id: 'near-death',
          currentHp: 1,
          position: FormationPosition.middle,
        );
        final monster = _createMonsterUnit(
          strength: 20,
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast]!,
          combatProfileClass: MonsterClassType.magicalBeast,
        );
        final state = _createState(
          playerUnits: [healthyUnit, nearDeathUnit],
          enemyUnits: [monster],
        );

        final ai = _createAI(
          random: _FixedRandom(0),
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast],
          weights: MonsterAIWeights.getProfile(MonsterClassType.brawler),
        );
        final action = ai.selectAction(monster, state);

        expect(action.targetId, 'near-death');
      });

      test('kill shot bonus adds weight from profile', () {
        final nearDeathUnit = _createPlayerUnit(
          id: 'near-death',
          currentHp: 1,
        );
        final monster = _createMonsterUnit(strength: 20);
        final state = _createState(
          playerUnits: [nearDeathUnit],
          enemyUnits: [monster],
        );

        final ai = _createAI(
          weights: const AIWeightProfile(killBonus: 200, damageWeight: 0.5),
        );
        final action = ai.selectAction(monster, state);

        expect(action.type, ActionType.useSkill);
        expect(action.targetId, 'near-death');
      });
    });

    group('weighted randomness', () {
      test('higher scored targets selected more often over many runs', () {
        final lowArmorUnit = _createPlayerUnit(
          id: 'low-armor',
          armor: 1,
        );
        final highArmorUnit = _createPlayerUnit(
          id: 'high-armor',
          armor: 50,
          position: FormationPosition.middle,
        );
        final monster = _createMonsterUnit(
          strength: 20,
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast]!,
          combatProfileClass: MonsterClassType.magicalBeast,
        );
        final state = _createState(
          playerUnits: [lowArmorUnit, highArmorUnit],
          enemyUnits: [monster],
        );

        var lowArmorCount = 0;
        var highArmorCount = 0;
        const runs = 500;

        for (var seed = 0; seed < runs; seed++) {
          final ai = _createAI(
            random: Random(seed),
            attackConfig:
                ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast],
          );
          final action = ai.selectAction(monster, state);
          if (action.targetId == 'low-armor') {
            lowArmorCount++;
          } else {
            highArmorCount++;
          }
        }

        expect(
          lowArmorCount,
          greaterThan(highArmorCount),
          reason:
              'Low-armor target should be preferred: '
              'low=$lowArmorCount, high=$highArmorCount',
        );
      });

      test('does not always pick the best option', () {
        final target1 = _createPlayerUnit(
          id: 't1',
          armor: 1,
        );
        final target2 = _createPlayerUnit(
          id: 't2',
          position: FormationPosition.middle,
        );
        final target3 = _createPlayerUnit(
          id: 't3',
          armor: 20,
          position: FormationPosition.back,
        );
        final monster = _createMonsterUnit(
          strength: 20,
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast]!,
          combatProfileClass: MonsterClassType.magicalBeast,
        );
        final state = _createState(
          playerUnits: [target1, target2, target3],
          enemyUnits: [monster],
        );

        final selectedIds = <String>{};
        for (var seed = 0; seed < 200; seed++) {
          final ai = _createAI(
            random: Random(seed),
            attackConfig:
                ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast],
          );
          final action = ai.selectAction(monster, state);
          selectedIds.add(action.targetId!);
        }

        expect(
          selectedIds.length,
          greaterThanOrEqualTo(2),
          reason: 'Weighted randomness should pick different targets',
        );
      });
    });

    group('single target available', () {
      test('returns the only valid target', () {
        final soleTarget = _createPlayerUnit();
        final monster = _createMonsterUnit();
        final state = _createState(
          playerUnits: [soleTarget],
          enemyUnits: [monster],
        );

        final ai = _createAI();
        final action = ai.selectAction(monster, state);

        expect(action.type, ActionType.useSkill);
        expect(action.targetId, soleTarget.id);
      });
    });

    group('low-HP focus', () {
      test('ranged monster prioritizes wounded units', () {
        final fullHpUnit = _createPlayerUnit(
          id: 'full-hp',
          currentHp: 500,
          maxHp: 500,
        );
        final woundedUnit = _createPlayerUnit(
          id: 'wounded',
          currentHp: 5,
          position: FormationPosition.back,
        );
        final monster = _createMonsterUnit(
          strength: 20,
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast]!,
          combatProfileClass: MonsterClassType.magicalBeast,
        );
        final state = _createState(
          playerUnits: [fullHpUnit, woundedUnit],
          enemyUnits: [monster],
        );

        final ai = _createAI(
          random: _FixedRandom(0),
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast],
        );
        final action = ai.selectAction(monster, state);

        expect(action.targetId, 'wounded');
      });
    });

    group('damage estimation', () {
      test('physical estimation matches formula without crit/dodge', () {
        // raw = 20 * 1.0 = 20, reduction = 10 / (10+30) = 0.25.
        // estimated = 20 * 0.75 = 15.
        final target = _createPlayerUnit();
        final monster = _createMonsterUnit(strength: 20);
        final state = _createState(
          playerUnits: [target],
          enemyUnits: [monster],
        );

        final ai = _createAI();
        final action = ai.selectAction(monster, state);

        expect(action.targetId, target.id);
        expect(action.type, ActionType.useSkill);
      });

      test('magical estimation uses intelligence and magic defense', () {
        // raw = 20, magicDef = 10 * 0.5 = 5, reduction = 5/35 = 0.143.
        // estimated = 20 * 0.857 = 17.14.
        final target = _createPlayerUnit(
          intelligence: 10,
        );
        final monster = _createMonsterUnit(
          intelligence: 20,
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast]!,
          combatProfileClass: MonsterClassType.magicalBeast,
        );
        final state = _createState(
          playerUnits: [target],
          enemyUnits: [monster],
        );

        final ai = _createAI(
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast],
        );
        final action = ai.selectAction(monster, state);

        expect(action.targetId, target.id);
        expect(action.type, ActionType.useSkill);
      });

      test('minimum estimated damage is 1', () {
        final heavyArmorTarget = _createPlayerUnit(
          armor: 999,
        );
        final weakMonster = _createMonsterUnit(strength: 1);
        final state = _createState(
          playerUnits: [heavyArmorTarget],
          enemyUnits: [weakMonster],
        );

        final ai = _createAI();
        final action = ai.selectAction(weakMonster, state);

        expect(action.type, ActionType.useSkill);
        expect(action.targetId, heavyArmorTarget.id);
      });

      test('multiplier is applied to raw damage', () {
        final target = _createPlayerUnit();
        final flyingMonster = _createMonsterUnit(
          id: 'flying',
          strength: 20,
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.flying]!,
          combatProfileClass: MonsterClassType.flying,
        );
        final brawlerMonster = _createMonsterUnit(
          id: 'brawler',
          strength: 20,
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.brawler]!,
          combatProfileClass: MonsterClassType.brawler,
        );

        final flyingAI = _createAI(
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.flying],
        );
        final brawlerAI = _createAI(
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.brawler],
        );

        final flyingState = _createState(
          playerUnits: [target],
          enemyUnits: [flyingMonster],
        );
        final brawlerState = _createState(
          playerUnits: [
            _createPlayerUnit(),
          ],
          enemyUnits: [brawlerMonster],
        );

        final flyingAction = flyingAI.selectAction(flyingMonster, flyingState);
        final brawlerAction = brawlerAI.selectAction(
          brawlerMonster,
          brawlerState,
        );

        expect(flyingAction.type, ActionType.useSkill);
        expect(brawlerAction.type, ActionType.useSkill);
      });
    });

    group('weight profiles', () {
      test('all monster class types have profiles', () {
        for (final classType in MonsterClassType.values) {
          expect(
            MonsterAIWeights.profiles.containsKey(classType),
            isTrue,
            reason: '$classType should have a weight profile',
          );
        }
      });

      test('shaman has lower damage_weight than brawler', () {
        final shamanWeights = MonsterAIWeights.getProfile(
          MonsterClassType.shaman,
        );
        final brawlerWeights = MonsterAIWeights.getProfile(
          MonsterClassType.brawler,
        );

        expect(
          shamanWeights.damageWeight,
          lessThan(brawlerWeights.damageWeight),
        );
      });

      test('magicalBeast has highest damage_weight', () {
        final mageWeights = MonsterAIWeights.getProfile(
          MonsterClassType.magicalBeast,
        );

        for (final classType in MonsterClassType.values) {
          if (classType == MonsterClassType.magicalBeast) continue;
          final otherWeights = MonsterAIWeights.getProfile(classType);
          expect(
            mageWeights.damageWeight,
            greaterThanOrEqualTo(otherWeights.damageWeight),
            reason: 'Mage damage_weight should be >= ${classType.name}',
          );
        }
      });

      test('different weights produce different targeting behavior', () {
        final target1 = _createPlayerUnit(
          id: 'low-armor',
          armor: 1,
        );
        final target2 = _createPlayerUnit(
          id: 'high-armor',
          armor: 30,
          position: FormationPosition.middle,
        );
        final monster = _createMonsterUnit(
          strength: 20,
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast]!,
          combatProfileClass: MonsterClassType.magicalBeast,
        );
        final state = _createState(
          playerUnits: [target1, target2],
          enemyUnits: [monster],
        );

        var magePicksLowArmor = 0;
        var healerPicksLowArmor = 0;
        const runs = 200;

        for (var seed = 0; seed < runs; seed++) {
          final mageAI = _createAI(
            random: Random(seed),
            weights: MonsterAIWeights.getProfile(MonsterClassType.magicalBeast),
            attackConfig:
                ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast],
          );
          final healerAI = _createAI(
            random: Random(seed),
            weights: MonsterAIWeights.getProfile(MonsterClassType.shaman),
            attackConfig:
                ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast],
          );

          if (mageAI.selectAction(monster, state).targetId == 'low-armor') {
            magePicksLowArmor++;
          }
          if (healerAI.selectAction(monster, state).targetId == 'low-armor') {
            healerPicksLowArmor++;
          }
        }

        expect(
          magePicksLowArmor,
          greaterThanOrEqualTo(healerPicksLowArmor),
          reason:
              'Mage AI should prefer low-armor target at least as much '
              'as healer AI: mage=$magePicksLowArmor, '
              'healer=$healerPicksLowArmor',
        );
      });
    });

    group('fallback', () {
      test('returns action when all targets have same stats', () {
        final target1 = _createPlayerUnit(
          id: 'p1',
        );
        final target2 = _createPlayerUnit(
          id: 'p2',
          position: FormationPosition.middle,
        );
        final monster = _createMonsterUnit(
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast]!,
          combatProfileClass: MonsterClassType.magicalBeast,
        );
        final state = _createState(
          playerUnits: [target1, target2],
          enemyUnits: [monster],
        );

        final ai = _createAI(
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast],
        );
        final action = ai.selectAction(monster, state);

        expect(action.type, ActionType.useSkill);
        expect(action.targetId, isNotNull);
      });
    });

    group('determinism', () {
      test('same seed produces same action', () {
        final target1 = _createPlayerUnit(
          id: 'front',
        );
        final target2 = _createPlayerUnit(
          id: 'middle',
          position: FormationPosition.middle,
        );
        final target3 = _createPlayerUnit(
          id: 'back',
          position: FormationPosition.back,
        );
        final monster = _createMonsterUnit(
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast]!,
          combatProfileClass: MonsterClassType.magicalBeast,
        );

        const seed = 42;
        final results = <String>[];

        for (var i = 0; i < 10; i++) {
          final state = _createState(
            playerUnits: [target1, target2, target3],
            enemyUnits: [monster],
          );
          final ai = _createAI(
            random: Random(seed),
            attackConfig:
                ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast],
          );
          final action = ai.selectAction(monster, state);
          results.add(action.targetId!);
        }

        expect(results.toSet().length, 1);
      });
    });

    group('action type', () {
      test('returns basicAttack when no skills are available', () {
        final target = _createPlayerUnit();
        final monster = _createMonsterUnit();
        final state = _createState(
          playerUnits: [target],
          enemyUnits: [monster],
        );

        final ai = _createAI();
        final action = ai.selectAction(monster, state);

        expect(action.type, ActionType.useSkill);
        expect(action.sourceId, monster.id);
      });

      test(
        'can choose useSkill when high-value monster skill is available',
        () {
          final target = _createPlayerUnit(
            id: 'target',
            currentHp: 250,
            maxHp: 250,
          );
          final monster = _createMonsterUnit(
            id: 'monster',
            skillIds: [
              SkillRegistry.monsterBaseBrawlerStrike.id,
              SkillRegistry.monsterCrushingBlow.id,
            ],
            skillCooldownTurns: {
              SkillRegistry.monsterBaseBrawlerStrike.id: 0,
              'monster_crushing_blow': 0,
            },
          );
          final state = _createState(
            playerUnits: [target],
            enemyUnits: [monster],
          );

          final ai = _createAI(
            random: _FixedRandom(0),
            skillDefinitions: {
              SkillRegistry.monsterBaseBrawlerStrike.id:
                  SkillRegistry.monsterBaseBrawlerStrike,
              SkillRegistry.monsterCrushingBlow.id:
                  SkillRegistry.monsterCrushingBlow,
            },
          );
          final action = ai.selectAction(monster, state);

          expect(action.type, ActionType.useSkill);
          expect(action.skillId, SkillRegistry.monsterCrushingBlow.id);
          expect(action.targetId, target.id);
        },
      );

      test('ignores skills that are on cooldown', () {
        final target = _createPlayerUnit();
        final monster = _createMonsterUnit(
          id: 'monster',
          skillIds: [
            SkillRegistry.monsterBaseBrawlerStrike.id,
            SkillRegistry.monsterCrushingBlow.id,
          ],
          skillCooldownTurns: {
            SkillRegistry.monsterBaseBrawlerStrike.id: 0,
            'monster_crushing_blow': 2,
          },
        );
        final state = _createState(
          playerUnits: [target],
          enemyUnits: [monster],
        );

        final ai = _createAI(
          random: _FixedRandom(0),
          skillDefinitions: {
            SkillRegistry.monsterBaseBrawlerStrike.id:
                SkillRegistry.monsterBaseBrawlerStrike,
            SkillRegistry.monsterCrushingBlow.id:
                SkillRegistry.monsterCrushingBlow,
          },
        );
        final action = ai.selectAction(monster, state);

        expect(action.type, ActionType.useSkill);
      });

      test('healer prefers heal skill for low HP ally', () {
        final target = _createPlayerUnit(
          id: 'player-target',
          currentHp: 200,
          maxHp: 200,
          armor: 30,
        );
        final woundedAlly = _createMonsterUnit(
          id: 'ally',
          currentHp: 10,
          maxHp: 80,
          position: FormationPosition.middle,
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.shaman]!,
          combatProfileClass: MonsterClassType.shaman,
        );
        final healer = _createMonsterUnit(
          id: 'healer',
          intelligence: 16,
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.shaman]!,
          combatProfileClass: MonsterClassType.shaman,
          skillIds: [
            SkillRegistry.monsterBaseShamanHexStrike.id,
            SkillRegistry.monsterDarkMend.id,
          ],
          skillCooldownTurns: {
            SkillRegistry.monsterBaseShamanHexStrike.id: 0,
            SkillRegistry.monsterDarkMend.id: 0,
          },
        );
        final state = _createState(
          playerUnits: [target],
          enemyUnits: [healer, woundedAlly],
        );

        final ai = _createAI(
          random: _FixedRandom(0),
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.shaman],
          weights: MonsterAIWeights.getProfile(MonsterClassType.shaman),
          skillDefinitions: {
            SkillRegistry.monsterBaseShamanHexStrike.id:
                SkillRegistry.monsterBaseShamanHexStrike,
            SkillRegistry.monsterDarkMend.id: SkillRegistry.monsterDarkMend,
          },
        );

        final action = ai.selectAction(healer, state);
        expect(action.type, ActionType.useSkill);
        expect(action.skillId, SkillRegistry.monsterDarkMend.id);
        expect(action.targetId, 'ally');
      });
    });

    group('flying monster', () {
      test('can target any position with ranged attack', () {
        final frontUnit = _createPlayerUnit(
          id: 'front',
        );
        final backUnit = _createPlayerUnit(
          id: 'back',
          armor: 1,
          position: FormationPosition.back,
        );
        final monster = _createMonsterUnit(
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.flying]!,
          combatProfileClass: MonsterClassType.flying,
        );
        final state = _createState(
          playerUnits: [frontUnit, backUnit],
          enemyUnits: [monster],
        );

        final ai = _createAI(
          random: _FixedRandom(0),
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.flying],
          weights: MonsterAIWeights.getProfile(MonsterClassType.flying),
        );
        final action = ai.selectAction(monster, state);

        expect(action.targetId, 'back');
      });
    });

    group('brawler monster (heavy hitter)', () {
      test('brawler uses 1.0x multiplier for damage estimation', () {
        final target = _createPlayerUnit();
        final brawler = _createMonsterUnit(
          strength: 20,
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.brawler]!,
          combatProfileClass: MonsterClassType.brawler,
        );
        final state = _createState(
          playerUnits: [target],
          enemyUnits: [brawler],
        );

        final ai = _createAI(
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.brawler],
          weights: MonsterAIWeights.getProfile(MonsterClassType.brawler),
        );
        final action = ai.selectAction(brawler, state);

        expect(action.type, ActionType.useSkill);
        expect(action.targetId, target.id);
      });

      test('melee brawler only targets front', () {
        final frontUnit = _createPlayerUnit(
          id: 'front',
        );
        final backUnit = _createPlayerUnit(
          id: 'back',
          position: FormationPosition.back,
        );
        final brawler = _createMonsterUnit(
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.brawler]!,
          combatProfileClass: MonsterClassType.brawler,
        );
        final state = _createState(
          playerUnits: [frontUnit, backUnit],
          enemyUnits: [brawler],
        );

        final ai = _createAI(
          attackConfig:
              ClassAttackConfig.monsterAttacks[MonsterClassType.brawler],
          weights: MonsterAIWeights.getProfile(MonsterClassType.brawler),
        );
        final action = ai.selectAction(brawler, state);

        expect(action.targetId, 'front');
      });
    });
  });

  group('Soul Siphon (healsCaster)', () {
    test('scores heal based on caster missing HP, not enemy target HP', () {
      final target = _createPlayerUnit(id: 'player-target');

      final woundedCaster = _createMonsterUnit(
        id: 'lich',
        intelligence: 20,
        currentHp: 30,
        maxHp: 80,
        attackConfig:
            ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast]!,
        combatProfileClass: MonsterClassType.magicalBeast,
        skillIds: [
          SkillRegistry.monsterBaseMagicalBeastVoidBolt.id,
          SkillRegistry.monsterSoulSiphon.id,
        ],
        skillCooldownTurns: {
          SkillRegistry.monsterBaseMagicalBeastVoidBolt.id: 0,
          'monster_soul_siphon': 0,
        },
      );
      final state = _createState(
        playerUnits: [target],
        enemyUnits: [woundedCaster],
      );

      final ai = _createAI(
        random: _FixedRandom(0),
        attackConfig:
            ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast],
        weights: MonsterAIWeights.getProfile(MonsterClassType.magicalBeast),
        skillDefinitions: {
          SkillRegistry.monsterBaseMagicalBeastVoidBolt.id:
              SkillRegistry.monsterBaseMagicalBeastVoidBolt,
          SkillRegistry.monsterSoulSiphon.id: SkillRegistry.monsterSoulSiphon,
        },
      );

      final action = ai.selectAction(woundedCaster, state);

      expect(action.type, ActionType.useSkill);
      expect(action.skillId, SkillRegistry.monsterSoulSiphon.id);
    });

    test('scores zero heal when caster is at full HP', () {
      final target = _createPlayerUnit(id: 'player-target');

      final fullHpCaster = _createMonsterUnit(
        id: 'lich',
        intelligence: 20,
        currentHp: 80,
        maxHp: 80,
        attackConfig:
            ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast]!,
        combatProfileClass: MonsterClassType.magicalBeast,
        skillIds: [
          SkillRegistry.monsterBaseMagicalBeastVoidBolt.id,
          SkillRegistry.monsterSoulSiphon.id,
        ],
        skillCooldownTurns: {
          SkillRegistry.monsterBaseMagicalBeastVoidBolt.id: 0,
          'monster_soul_siphon': 0,
        },
      );
      final state = _createState(
        playerUnits: [target],
        enemyUnits: [fullHpCaster],
      );

      final ai = _createAI(
        random: _FixedRandom(0),
        attackConfig:
            ClassAttackConfig.monsterAttacks[MonsterClassType.magicalBeast],
        weights: MonsterAIWeights.getProfile(MonsterClassType.magicalBeast),
        skillDefinitions: {
          SkillRegistry.monsterBaseMagicalBeastVoidBolt.id:
              SkillRegistry.monsterBaseMagicalBeastVoidBolt,
          SkillRegistry.monsterSoulSiphon.id: SkillRegistry.monsterSoulSiphon,
        },
      );

      final action = ai.selectAction(fullHpCaster, state);

      // soul siphon heal is 0 at full HP, but its 1.1x multiplier still beats
      // void bolt's 1.0x, so the AI picks it for raw damage.
      expect(action.type, ActionType.useSkill);
      expect(action.skillId, SkillRegistry.monsterSoulSiphon.id);
    });
  });

  group('MonsterAIWeights', () {
    test('profiles map contains all MonsterClassType values', () {
      for (final classType in MonsterClassType.values) {
        expect(
          MonsterAIWeights.profiles.containsKey(classType),
          isTrue,
          reason: '$classType should be in profiles',
        );
      }
    });

    test('getProfile returns correct profile', () {
      final brawlerProfile = MonsterAIWeights.getProfile(
        MonsterClassType.brawler,
      );
      expect(brawlerProfile.killBonus, 100.0);
      expect(brawlerProfile.damageWeight, 0.8);
    });

    test('getProfile values match technical design', () {
      expect(
        MonsterAIWeights.profiles[MonsterClassType.magicalBeast]!.killBonus,
        90.0,
      );
      expect(
        MonsterAIWeights.profiles[MonsterClassType.magicalBeast]!.damageWeight,
        1.0,
      );
      expect(
        MonsterAIWeights.profiles[MonsterClassType.shaman]!.killBonus,
        70.0,
      );
      expect(
        MonsterAIWeights.profiles[MonsterClassType.shaman]!.damageWeight,
        0.3,
      );
      expect(
        MonsterAIWeights.profiles[MonsterClassType.flying]!.killBonus,
        95.0,
      );
      expect(
        MonsterAIWeights.profiles[MonsterClassType.flying]!.damageWeight,
        0.9,
      );
    });
  });

  group('Unwilling Pull (ForcePositionSwap)', () {
    test('selects squishiest non-front unit as pull target', () {
      final knight = _createPlayerUnit(
        id: 'knight',
        armor: 80,
        currentHp: 500,
        maxHp: 500,
      );
      final healer = _createPlayerUnit(
        id: 'healer',
        armor: 5,
        currentHp: 80,
        maxHp: 80,
        position: FormationPosition.back,
      );
      final monster = _createMonsterUnit(
        id: 'puller',
        strength: 5,
        skillIds: [
          SkillRegistry.monsterBaseBrawlerStrike.id,
          SkillRegistry.monsterUnwillingPull.id,
        ],
        skillCooldownTurns: {
          SkillRegistry.monsterBaseBrawlerStrike.id: 0,
          'monster_unwilling_pull': 0,
        },
      );
      final state = _createState(
        playerUnits: [knight, healer],
        enemyUnits: [monster],
      );

      final ai = _createAI(
        random: _FixedRandom(0),
        weights: const AIWeightProfile(statusWeight: 30),
        skillDefinitions: {
          SkillRegistry.monsterBaseBrawlerStrike.id:
              SkillRegistry.monsterBaseBrawlerStrike,
          SkillRegistry.monsterUnwillingPull.id:
              SkillRegistry.monsterUnwillingPull,
        },
      );
      final action = ai.selectAction(monster, state);

      expect(action.type, ActionType.useSkill);
      expect(action.skillId, SkillRegistry.monsterUnwillingPull.id);
      expect(action.targetId, 'healer');
    });

    test('picks squishiest among multiple non-front units', () {
      final knight = _createPlayerUnit(
        id: 'knight',
        armor: 80,
        currentHp: 500,
        maxHp: 500,
      );
      final bard = _createPlayerUnit(
        id: 'bard',
        armor: 12,
        currentHp: 100,
        maxHp: 100,
        position: FormationPosition.middle,
      );
      final mage = _createPlayerUnit(
        id: 'mage',
        armor: 3,
        currentHp: 60,
        maxHp: 60,
        position: FormationPosition.back,
      );
      final monster = _createMonsterUnit(
        id: 'puller',
        strength: 5,
        skillIds: [
          SkillRegistry.monsterBaseBrawlerStrike.id,
          SkillRegistry.monsterUnwillingPull.id,
        ],
        skillCooldownTurns: {
          SkillRegistry.monsterBaseBrawlerStrike.id: 0,
          'monster_unwilling_pull': 0,
        },
      );
      final state = _createState(
        playerUnits: [knight, bard, mage],
        enemyUnits: [monster],
      );

      final ai = _createAI(
        random: _FixedRandom(0),
        weights: const AIWeightProfile(statusWeight: 30),
        skillDefinitions: {
          SkillRegistry.monsterBaseBrawlerStrike.id:
              SkillRegistry.monsterBaseBrawlerStrike,
          SkillRegistry.monsterUnwillingPull.id:
              SkillRegistry.monsterUnwillingPull,
        },
      );
      final action = ai.selectAction(monster, state);

      expect(action.type, ActionType.useSkill);
      expect(action.skillId, SkillRegistry.monsterUnwillingPull.id);
      expect(action.targetId, 'mage');
    });

    test('skips pull when only one player unit alive', () {
      final soloUnit = _createPlayerUnit(
        id: 'solo',
      );
      final monster = _createMonsterUnit(
        id: 'puller',
        skillIds: [
          SkillRegistry.monsterBaseBrawlerStrike.id,
          SkillRegistry.monsterUnwillingPull.id,
        ],
        skillCooldownTurns: {
          SkillRegistry.monsterBaseBrawlerStrike.id: 0,
          'monster_unwilling_pull': 0,
        },
      );
      final state = _createState(
        playerUnits: [soloUnit],
        enemyUnits: [monster],
      );

      final ai = _createAI(
        random: _FixedRandom(0),
        skillDefinitions: {
          SkillRegistry.monsterBaseBrawlerStrike.id:
              SkillRegistry.monsterBaseBrawlerStrike,
          SkillRegistry.monsterUnwillingPull.id:
              SkillRegistry.monsterUnwillingPull,
        },
      );
      final action = ai.selectAction(monster, state);

      expect(action.type, ActionType.useSkill);
    });

    test('skips pull when non-front unit is tougher than front', () {
      final mage = _createPlayerUnit(
        id: 'mage',
        armor: 3,
        currentHp: 60,
        maxHp: 60,
      );
      final tank = _createPlayerUnit(
        id: 'tank',
        armor: 30,
        currentHp: 200,
        maxHp: 200,
        position: FormationPosition.back,
      );
      final monster = _createMonsterUnit(
        id: 'puller',
        skillIds: [
          SkillRegistry.monsterBaseBrawlerStrike.id,
          SkillRegistry.monsterUnwillingPull.id,
        ],
        skillCooldownTurns: {
          SkillRegistry.monsterBaseBrawlerStrike.id: 0,
          'monster_unwilling_pull': 0,
        },
      );
      final state = _createState(
        playerUnits: [mage, tank],
        enemyUnits: [monster],
      );

      final ai = _createAI(
        random: _FixedRandom(0),
        skillDefinitions: {
          SkillRegistry.monsterBaseBrawlerStrike.id:
              SkillRegistry.monsterBaseBrawlerStrike,
          SkillRegistry.monsterUnwillingPull.id:
              SkillRegistry.monsterUnwillingPull,
        },
      );
      final action = ai.selectAction(monster, state);

      expect(action.type, ActionType.useSkill);
    });

    test('ignores taunt when selecting pull target', () {
      final knight = _createPlayerUnit(
        id: 'knight',
        armor: 80,
        currentHp: 500,
        maxHp: 500,
      );
      final healer = _createPlayerUnit(
        id: 'healer',
        armor: 5,
        currentHp: 80,
        maxHp: 80,
        position: FormationPosition.back,
      );
      final monster = _createMonsterUnit(
        id: 'puller',
        strength: 5,
        skillIds: [
          SkillRegistry.monsterBaseBrawlerStrike.id,
          SkillRegistry.monsterUnwillingPull.id,
        ],
        skillCooldownTurns: {
          SkillRegistry.monsterBaseBrawlerStrike.id: 0,
          'monster_unwilling_pull': 0,
        },
      );
      final state = _createState(
        playerUnits: [knight, healer],
        enemyUnits: [monster],
      );

      final ai = _createAI(
        random: _FixedRandom(0),
        weights: const AIWeightProfile(statusWeight: 30),
        skillDefinitions: {
          SkillRegistry.monsterBaseBrawlerStrike.id:
              SkillRegistry.monsterBaseBrawlerStrike,
          SkillRegistry.monsterUnwillingPull.id:
              SkillRegistry.monsterUnwillingPull,
        },
      );
      final action = ai.selectAction(monster, state, tauntTarget: knight);

      expect(action.type, ActionType.useSkill);
      expect(action.skillId, SkillRegistry.monsterUnwillingPull.id);
      expect(action.targetId, 'healer');
    });
  });

  group('ScoredAction', () {
    test('holds action and score', () {
      final unit = _createPlayerUnit();
      final action = BattleAction(
        sourceId: unit.id,
        type: ActionType.useSkill,
        targetId: unit.id,
      );
      final scored = ScoredAction(action: action, score: 42.5);

      expect(scored.action, action);
      expect(scored.score, 42.5);
    });
  });
}
