import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/battle/domain/engine/battle_engine.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/ai_strategy.dart';
import 'package:scope/features/battle/domain/models/battle_action.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_outcome.dart';
import 'package:scope/features/battle/domain/models/battle_state.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/damage_type.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/domain/models/target_scope.dart';
import 'package:scope/features/battle/domain/models/trigger_types.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';

import '../../helpers/basic_attack_test_helper.dart';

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

class MockEffectSystem extends Mock implements EffectSystem {}

class _FakeTriggerContext extends Fake implements TriggerContext {}

class _FakeBattleUnit extends Fake implements BattleUnit {}

final Map<String, SkillDefinition> _testSkillDefs = {};

class _SimpleAttackAI implements AIStrategy {
  @override
  BattleAction selectAction(
    BattleUnit self,
    BattleState state, {
    BattleUnit? tauntTarget,
  }) {
    final targets = state.alivePlayerUnits;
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
      targetId: targets.first.id,
    );
  }
}

class _SkillUsingAI implements AIStrategy {
  _SkillUsingAI(this.skillId);

  final String skillId;

  @override
  BattleAction selectAction(
    BattleUnit self,
    BattleState state, {
    BattleUnit? tauntTarget,
  }) {
    final targets = state.alivePlayerUnits;
    return BattleAction(
      sourceId: self.id,
      type: ActionType.useSkill,
      targetId: targets.first.id,
      skillId: skillId,
    );
  }
}

class _AllySkillUsingAI implements AIStrategy {
  _AllySkillUsingAI(this.skillId);

  final String skillId;

  @override
  BattleAction selectAction(
    BattleUnit self,
    BattleState state, {
    BattleUnit? tauntTarget,
  }) {
    final allies = self.side == BattleUnitSide.enemy
        ? state.aliveEnemyUnits
        : state.alivePlayerUnits;
    return BattleAction(
      sourceId: self.id,
      type: ActionType.useSkill,
      targetId: allies.first.id,
      skillId: skillId,
    );
  }
}

class _TargetedSkillAI implements AIStrategy {
  _TargetedSkillAI({required this.skillId, required this.targetId});

  final String skillId;
  final String targetId;

  @override
  BattleAction selectAction(
    BattleUnit self,
    BattleState state, {
    BattleUnit? tauntTarget,
  }) {
    return BattleAction(
      sourceId: self.id,
      type: ActionType.useSkill,
      targetId: targetId,
      skillId: skillId,
    );
  }
}

int _idCounter = 0;
final _combatSheetService = CombatSheetService();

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
    skillIds: [basicSkill.id],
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
  final resolvedSkillIds = skillIds.isEmpty
      ? <String>[
          () {
            final basicSkill = buildTestBasicAttackSkill(
              unitId: resolvedId,
              targetScope: basicAttackTargetScope,
              damageType: basicAttackDamageType,
              damageMultiplier: basicAttackMultiplier,
            );
            _testSkillDefs[basicSkill.id] = basicSkill;
            return basicSkill.id;
          }(),
        ]
      : skillIds;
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
  );
}

BattleUnit createAvatar({
  String id = 'avatar',
  int hp = 200,
  int armor = 10,
  int strength = 25,
  int speed = 15,
  int luck = 0,
}) {
  final baseStats = BattleCombatStats(
    armor: armor,
    strength: strength,
    intelligence: 10,
    speed: speed,
    luck: luck,
    vitality: hp ~/ 10,
  );
  return BattleUnit(
    id: id,
    name: 'Avatar',
    imagePath: 'test.png',
    side: BattleUnitSide.player,
    sourceType: BattleUnitType.avatar,
    baseStats: baseStats,
    combatSheet: _combatSheetService.derive(
      baseline: _defaultBaseline,
      identityAttributes: baseStats,
    ),
    currentHp: hp,
    maxHp: hp,
    position: FormationPosition.front,
    classAttackConfig: const ClassAttackConfig(),
  );
}

BattleUnit createBoss({
  String id = 'boss',
  int hp = 100,
  int armor = 5,
  int strength = 15,
  int speed = 10,
  int luck = 0,
}) {
  final baseStats = BattleCombatStats(
    armor: armor,
    strength: strength,
    intelligence: 10,
    speed: speed,
    luck: luck,
    vitality: hp ~/ 10,
  );
  return BattleUnit(
    id: id,
    name: 'Boss',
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
    position: FormationPosition.front,
    classAttackConfig: const ClassAttackConfig(),
  );
}

List<T> eventsOfType<T extends BattleEvent>(List<BattleEvent> events) {
  return events.whereType<T>().toList();
}

void main() {
  setUp(() {
    _idCounter = 0;
  });

  setUpAll(() {
    registerFallbackValue(TriggerType.turnStart);
    registerFallbackValue(_FakeTriggerContext());
    registerFallbackValue(_FakeBattleUnit());
    registerFallbackValue(StatType.strength);
    registerFallbackValue(<BattleUnit>[]);
    registerFallbackValue(
      BattleState(
        phase: BattlePhase.setup,
        units: const {},
        playerUnitIds: const [],
        enemyUnitIds: const [],
      ),
    );
  });

  group('Initialization', () {
    test('starts in setup phase with correct units', () {
      final player = createPlayerUnit();
      final enemy = createEnemyUnit();

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
      );

      expect(engine.state.phase, BattlePhase.setup);
      expect(engine.state.playerUnits, hasLength(1));
      expect(engine.state.enemyUnits, hasLength(1));
    });
  });

  group('startBattle', () {
    test('transitions to awaitingAction when player unit acts first', () {
      final player = createPlayerUnit(speed: 20);
      final enemy = createEnemyUnit();

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      );

      final result = engine.startBattle();

      expect(engine.state.phase, BattlePhase.awaitingAction);
      expect(result.battleEnded, isFalse);
    });

    test('emits TurnStarted events', () {
      final player = createPlayerUnit(speed: 20);
      final enemy = createEnemyUnit();

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      );

      final result = engine.startBattle();
      final events = result.events;

      final turnStarted = events.whereType<TurnStarted>().first;
      expect(turnStarted.unitId, player.id);
    });

    test('turn order respects speed - higher speed first', () {
      final slowPlayer = createPlayerUnit(id: 'slow', speed: 5);
      final fastEnemy = createEnemyUnit(id: 'fast', speed: 20);

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [slowPlayer],
        enemyUnits: [fastEnemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      );

      final result = engine.startBattle();

      final firstTurnStarted = eventsOfType<TurnStarted>(result.events).first;
      expect(firstTurnStarted.unitId, 'fast');
    });

    test('auto-executes leading monster turns before player turn', () {
      final player = createPlayerUnit(id: 'player', speed: 5, hp: 200);
      final enemy = createEnemyUnit(id: 'enemy', speed: 20);

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      );

      final result = engine.startBattle();

      final damageEvents = eventsOfType<DamageDealt>(result.events);
      expect(damageEvents, hasLength(1));
      expect(damageEvents.first.attackerId, 'enemy');
      expect(damageEvents.first.targetId, 'player');

      expect(engine.state.phase, BattlePhase.awaitingAction);
      expect(engine.state.activeUnit?.id, 'player');
    });

    test('speed tie broken in favor of player', () {
      final player = createPlayerUnit(id: 'player');
      final enemy = createEnemyUnit(id: 'enemy', speed: 10);

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      );

      final result = engine.startBattle();

      final firstTurnStarted = eventsOfType<TurnStarted>(result.events).first;
      expect(firstTurnStarted.unitId, 'player');
      expect(engine.state.phase, BattlePhase.awaitingAction);
    });
  });

  group('executePlayerAction', () {
    test('applies damage and emits DamageDealt event', () {
      final player = createPlayerUnit(speed: 20, hp: 200);
      final enemy = createEnemyUnit(hp: 100);

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();

      final result = engine.executePlayerAction(
        basicAttackActionById(player.id, targetId: enemy.id),
      );

      final damageEvents = eventsOfType<DamageDealt>(result.events);
      final playerDamage = damageEvents.where(
        (e) => e.attackerId == player.id,
      );
      expect(playerDamage, isNotEmpty);
      expect(playerDamage.first.damage, greaterThan(0));
    });

    test('reduces target HP', () {
      final player = createPlayerUnit(speed: 20, strength: 15, hp: 200);
      final enemy = createEnemyUnit(hp: 100);

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();
      final hpBefore = engine.state.units[enemy.id]!.currentHp;

      engine.executePlayerAction(
        basicAttackActionById(player.id, targetId: enemy.id),
      );

      expect(engine.state.units[enemy.id]!.currentHp, lessThan(hpBefore));
    });
  });

  group('monster auto-turn', () {
    test(
      'monsters auto-execute after player action and events are batched',
      () {
        final player = createPlayerUnit(
          id: 'player',
          speed: 30,
          strength: 5,
          hp: 500,
        );
        final enemy1 = createEnemyUnit(
          id: 'enemy1',
          speed: 20,
          strength: 3,
          hp: 200,
        );
        final enemy2 = createEnemyUnit(
          id: 'enemy2',
          speed: 10,
          strength: 3,
          hp: 200,
          position: FormationPosition.middle,
        );

        final engine = BattleEngine(
          skillDefinitions: _testSkillDefs,
          playerUnits: [player],
          enemyUnits: [enemy1, enemy2],
          effectSystem: EffectSystem(),
          random: Random(42),
        )..startBattle();

        final result = engine.executePlayerAction(
          basicAttackActionById(player.id, targetId: enemy1.id),
        );

        final damageEvents = eventsOfType<DamageDealt>(result.events);
        expect(damageEvents, hasLength(3));

        final enemyAttacks = damageEvents
            .where((e) => e.targetId == 'player')
            .toList();
        expect(enemyAttacks, hasLength(2));
      },
    );

    test('enemy basic attack emits SkillUsed event for status indicator', () {
      final player = createPlayerUnit(
        id: 'player',
        speed: 30,
        hp: 500,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        speed: 20,
        hp: 200,
        skillIds: [SkillRegistry.monsterBaseBrawlerStrike.id],
      );

      final engine = BattleEngine(
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();

      final result = engine.executePlayerAction(
        basicAttackActionById(player.id, targetId: enemy.id),
      );

      final enemySkillUsed = eventsOfType<SkillUsed>(
        result.events,
      ).where((event) => event.casterId == enemy.id).toList();

      expect(enemySkillUsed, hasLength(1));
      expect(
        enemySkillUsed.first.skillId,
        SkillRegistry.monsterBaseBrawlerStrike.id,
      );
      expect(
        enemySkillUsed.first.skillName,
        SkillRegistry.monsterBaseBrawlerStrike.name,
      );
    });
  });

  group('kill and formation compression', () {
    test('killing front unit emits UnitDefeated and FormationShifted', () {
      final player = createPlayerUnit(speed: 20, strength: 100, hp: 500);
      final frontEnemy = createEnemyUnit(
        id: 'front_enemy',
        hp: 10,
      );
      final middleEnemy = createEnemyUnit(
        id: 'middle_enemy',
        hp: 200,
        position: FormationPosition.middle,
      );

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [frontEnemy, middleEnemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();

      final result = engine.executePlayerAction(
        basicAttackActionById(player.id, targetId: frontEnemy.id),
      );

      final defeated = eventsOfType<UnitDefeated>(result.events);
      expect(defeated, hasLength(1));
      expect(defeated.first.unitId, 'front_enemy');
      expect(defeated.first.killerId, player.id);

      final shifted = eventsOfType<FormationShifted>(result.events);
      expect(shifted, hasLength(1));
      expect(shifted.first.side, BattleUnitSide.enemy);
      expect(
        shifted.first.newPositions['middle_enemy'],
        FormationPosition.front,
      );

      expect(
        engine.state.units['middle_enemy']!.position,
        FormationPosition.front,
      );
    });
  });

  group('victory', () {
    test('all enemies dead triggers BattleEnded with victory', () {
      final player = createPlayerUnit(speed: 20, strength: 200);
      final enemy = createEnemyUnit(hp: 10);

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();

      final result = engine.executePlayerAction(
        basicAttackActionById(player.id, targetId: enemy.id),
      );

      expect(result.battleEnded, isTrue);
      expect(result.outcome?.result, BattleResult.victory);
      expect(engine.state.phase, BattlePhase.victory);

      final ended = eventsOfType<BattleEnded>(result.events);
      expect(ended, hasLength(1));
      expect(ended.first.outcome.result, BattleResult.victory);
    });

    test('victory outcome contains survivor info', () {
      final player = createPlayerUnit(
        id: 'player',
        speed: 20,
        strength: 200,
      );
      final enemy = createEnemyUnit(hp: 10);

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();

      final result = engine.executePlayerAction(
        basicAttackActionById(player.id, targetId: enemy.id),
      );

      expect(result.outcome!.survivors, hasLength(1));
      expect(result.outcome!.survivors.first.unitId, 'player');
      expect(
        result.outcome!.survivors.first.remainingHpPercent,
        equals(1.0),
      );
    });
  });

  group('defeat', () {
    test('all soldiers dead triggers BattleEnded with defeat', () {
      final player = createPlayerUnit(speed: 5, hp: 1);
      final enemy = createEnemyUnit(speed: 20, strength: 100);

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      );

      final result = engine.startBattle();

      expect(result.battleEnded, isTrue);
      expect(result.outcome?.result, BattleResult.defeat);
      expect(engine.state.phase, BattlePhase.defeat);
    });
  });

  group('multi-turn', () {
    test('turns continue after player action', () {
      final player = createPlayerUnit(
        id: 'player',
        speed: 20,
        strength: 5,
        hp: 500,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        strength: 3,
        hp: 500,
      );

      final engine =
          BattleEngine(
              skillDefinitions: _testSkillDefs,
              playerUnits: [player],
              enemyUnits: [enemy],
              effectSystem: EffectSystem(),
              random: Random(42),
            )
            ..startBattle()
            ..executePlayerAction(
              basicAttackActionById(player.id, targetId: enemy.id),
            );

      expect(engine.state.phase, BattlePhase.awaitingAction);
    });

    test('battle completes after multiple turns', () {
      final player = createPlayerUnit(
        id: 'player',
        speed: 20,
        strength: 1,
        hp: 200,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        strength: 5,
        hp: 500,
      );

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      );

      var result = engine.startBattle();
      var rounds = 0;
      while (!result.battleEnded) {
        rounds++;
        if (engine.state.phase == BattlePhase.awaitingAction) {
          result = engine.executePlayerAction(
            basicAttackActionById(
              engine.state.activeUnit!.id,
              targetId: engine.state.aliveEnemyUnits.first.id,
            ),
          );
        }
        if (rounds > 50) break;
      }

      expect(result.battleEnded, isTrue);
      expect(result.outcome, isNotNull);
      expect(rounds, greaterThan(1));
    });
  });

  group('dead unit skip', () {
    test('unit killed mid-round has later turn skipped', () {
      final player1 = createPlayerUnit(
        id: 'p1',
        speed: 30,
        strength: 200,
        hp: 500,
      );
      final player2 = createPlayerUnit(
        id: 'p2',
        speed: 25,
        strength: 5,
        hp: 500,
        position: FormationPosition.middle,
      );
      final enemy1 = createEnemyUnit(
        id: 'e1',
        speed: 10,
        hp: 10,
        strength: 3,
      );
      final enemy2 = createEnemyUnit(
        id: 'e2',
        hp: 500,
        strength: 3,
        position: FormationPosition.middle,
      );

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player1, player2],
        enemyUnits: [enemy1, enemy2],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();
      final result = engine.executePlayerAction(
        basicAttackActionById(player1.id, targetId: enemy1.id),
      );

      expect(engine.state.units['e1']!.isAlive, isFalse);

      final enemyDamage = eventsOfType<DamageDealt>(
        result.events,
      ).where((e) => e.attackerId == 'e1');
      expect(enemyDamage, isEmpty);
    });
  });

  group('1v1 battle', () {
    test('single soldier vs single monster full lifecycle', () {
      final player = createPlayerUnit(
        id: 'player',
        speed: 15,
        strength: 12,
        hp: 80,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        speed: 10,
        hp: 60,
      );

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      );

      var result = engine.startBattle();
      var turns = 0;

      while (!result.battleEnded) {
        if (engine.state.phase == BattlePhase.awaitingAction) {
          result = engine.executePlayerAction(
            basicAttackActionById(
              engine.state.activeUnit!.id,
              targetId: engine.state.aliveEnemyUnits.first.id,
            ),
          );
          turns++;
        }
        if (turns > 50) break;
      }

      expect(result.battleEnded, isTrue);
      expect(result.outcome, isNotNull);
      expect(
        result.outcome!.result,
        anyOf(BattleResult.victory, BattleResult.defeat),
      );
    });
  });

  group('EffectSystem hooks', () {
    late MockEffectSystem mockEffectSystem;

    setUp(() {
      mockEffectSystem = MockEffectSystem();
      when(() => mockEffectSystem.resolveTriggers(any(), any())).thenReturn([]);
      when(() => mockEffectSystem.shouldSkipTurn(any())).thenReturn(false);
      when(() => mockEffectSystem.getEffectiveStat(any(), any())).thenAnswer((
        invocation,
      ) {
        final stat = invocation.positionalArguments[0] as StatType;
        final unit = invocation.positionalArguments[1] as BattleUnit;
        return switch (stat) {
          StatType.strength => unit.combatSheet.attackPower,
          StatType.intelligence => unit.combatSheet.magicPower,
          StatType.armor => unit.combatSheet.armorRating,
          StatType.speed => unit.combatSheet.speedRating,
          StatType.luck ||
          StatType.vitality ||
          StatType.damageReduction ||
          StatType.dodge => 0,
        };
      });
      when(
        () => mockEffectSystem.getEffectiveMagicDefense(any()),
      ).thenAnswer((invocation) {
        final unit = invocation.positionalArguments[0] as BattleUnit;
        return unit.combatSheet.magicDefenseRating.toDouble();
      });
      when(
        () => mockEffectSystem.getEffectiveCritChance(any()),
      ).thenAnswer((invocation) {
        final unit = invocation.positionalArguments[0] as BattleUnit;
        return unit.combatSheet.critChance;
      });
      when(
        () => mockEffectSystem.getEffectiveDodgeChance(any()),
      ).thenAnswer((invocation) {
        final unit = invocation.positionalArguments[0] as BattleUnit;
        return unit.combatSheet.dodgeChance;
      });
      when(() => mockEffectSystem.getTauntTarget(any())).thenReturn(null);
      when(() => mockEffectSystem.tickUnitDurations(any())).thenReturn(
        (events: <BattleEvent>[], updatedUnit: null),
      );
      when(
        () => mockEffectSystem.getDamageReductionPercent(any()),
      ).thenReturn(0);
      when(
        () => mockEffectSystem.getSpeedModifierProduct(any()),
      ).thenReturn(1);
      when(
        () => mockEffectSystem.getEffectiveMaxHp(any()),
      ).thenAnswer((invocation) {
        final unit = invocation.positionalArguments[0] as BattleUnit;
        return unit.maxHp;
      });
      when(
        () => mockEffectSystem.getEffectiveParryChance(any()),
      ).thenReturn(0);
    });

    test('resolveTriggers called at turnStart for each acting unit', () {
      final player = createPlayerUnit(speed: 20, hp: 500);
      final enemy = createEnemyUnit(strength: 3, hp: 500);

      BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: mockEffectSystem,
        random: Random(42),
      ).startBattle();

      verify(
        () => mockEffectSystem.resolveTriggers(
          TriggerType.turnStart,
          any(),
        ),
      ).called(greaterThan(0));
    });

    test('resolveTriggers called at postDamage after attack', () {
      final player = createPlayerUnit(speed: 5, hp: 500);
      final enemy = createEnemyUnit(speed: 20, strength: 3, hp: 500);

      BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: mockEffectSystem,
        random: Random(42),
      ).startBattle();

      verify(
        () => mockEffectSystem.resolveTriggers(
          TriggerType.postDamage,
          any(),
        ),
      ).called(greaterThan(0));
    });

    test('resolveTriggers called at onDeath when unit killed', () {
      final player = createPlayerUnit(speed: 5, hp: 1);
      final enemy = createEnemyUnit(speed: 20, strength: 100);

      BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: mockEffectSystem,
        random: Random(42),
      ).startBattle();

      verify(
        () => mockEffectSystem.resolveTriggers(
          TriggerType.onDeath,
          any(),
        ),
      ).called(greaterThan(0));
    });

    test('shouldSkipTurn called before each unit acts', () {
      final player = createPlayerUnit(speed: 20, hp: 500);
      final enemy = createEnemyUnit(strength: 3, hp: 500);

      BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: mockEffectSystem,
        random: Random(42),
      ).startBattle();

      verify(
        () => mockEffectSystem.shouldSkipTurn(any()),
      ).called(greaterThan(0));
    });
  });

  group('CC skip', () {
    test('TurnSkipped emitted when shouldSkipTurn returns true', () {
      final mockEffectSystem = MockEffectSystem();
      when(() => mockEffectSystem.resolveTriggers(any(), any())).thenReturn([]);
      when(() => mockEffectSystem.getEffectiveStat(any(), any())).thenAnswer((
        invocation,
      ) {
        final stat = invocation.positionalArguments[0] as StatType;
        final unit = invocation.positionalArguments[1] as BattleUnit;
        return switch (stat) {
          StatType.strength => unit.combatSheet.attackPower,
          StatType.intelligence => unit.combatSheet.magicPower,
          StatType.armor => unit.combatSheet.armorRating,
          StatType.speed => unit.combatSheet.speedRating,
          StatType.luck ||
          StatType.vitality ||
          StatType.damageReduction ||
          StatType.dodge => 0,
        };
      });
      when(
        () => mockEffectSystem.getEffectiveMagicDefense(any()),
      ).thenAnswer((invocation) {
        final unit = invocation.positionalArguments[0] as BattleUnit;
        return unit.combatSheet.magicDefenseRating.toDouble();
      });
      when(
        () => mockEffectSystem.getEffectiveCritChance(any()),
      ).thenAnswer((invocation) {
        final unit = invocation.positionalArguments[0] as BattleUnit;
        return unit.combatSheet.critChance;
      });
      when(
        () => mockEffectSystem.getEffectiveDodgeChance(any()),
      ).thenAnswer((invocation) {
        final unit = invocation.positionalArguments[0] as BattleUnit;
        return unit.combatSheet.dodgeChance;
      });
      when(() => mockEffectSystem.getTauntTarget(any())).thenReturn(null);
      when(() => mockEffectSystem.getSkipReason(any())).thenReturn('cc');
      when(() => mockEffectSystem.tickUnitDurations(any())).thenReturn(
        (events: <BattleEvent>[], updatedUnit: null),
      );
      when(
        () => mockEffectSystem.getDamageReductionPercent(any()),
      ).thenReturn(0);
      when(
        () => mockEffectSystem.getSpeedModifierProduct(any()),
      ).thenReturn(1);
      when(
        () => mockEffectSystem.getEffectiveMaxHp(any()),
      ).thenAnswer((invocation) {
        final unit = invocation.positionalArguments[0] as BattleUnit;
        return unit.maxHp;
      });
      when(
        () => mockEffectSystem.getEffectiveParryChance(any()),
      ).thenReturn(0);

      when(() => mockEffectSystem.shouldSkipTurn(any())).thenAnswer((
        invocation,
      ) {
        final unit = invocation.positionalArguments[0] as BattleUnit;
        return unit.side == BattleUnitSide.enemy;
      });

      final player = createPlayerUnit(
        id: 'player',
        speed: 5,
        hp: 500,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        speed: 20,
        strength: 10,
        hp: 500,
      );

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: mockEffectSystem,
        random: Random(42),
      );

      final result = engine.startBattle();

      final skipped = eventsOfType<TurnSkipped>(result.events);
      expect(skipped, hasLength(1));
      expect(skipped.every((e) => e.unitId == 'enemy'), isTrue);

      final enemyDamage = eventsOfType<DamageDealt>(
        result.events,
      ).where((e) => e.attackerId == 'enemy');
      expect(enemyDamage, isEmpty);

      expect(engine.state.phase, BattlePhase.awaitingAction);
      expect(engine.state.activeUnit?.id, 'player');
    });
  });

  group('boss phase', () {
    test('starts directly without soldier pre-damage', () {
      final player = createPlayerUnit(
        id: 'soldier',
        speed: 20,
        strength: 20,
      );
      final enemy = createEnemyUnit(id: 'enemy', hp: 5);

      final engine =
          BattleEngine(
              skillDefinitions: _testSkillDefs,
              playerUnits: [player],
              enemyUnits: [enemy],
              effectSystem: EffectSystem(),
              random: Random(42),
            )
            ..startBattle()
            ..executePlayerAction(
              basicAttackActionById(player.id, targetId: enemy.id),
            );

      final avatar = createAvatar(hp: 500, strength: 50);
      final boss = createBoss(armor: 0);

      final bossResult = engine.executeBossPhase(
        avatar: avatar,
        boss: boss,
      );

      expect(bossResult.battleEnded, isTrue);
      expect(bossResult.outcome, isNotNull);
    });

    test('boss victory when boss HP reaches 0', () {
      final player = createPlayerUnit(speed: 20, strength: 200);
      final enemy = createEnemyUnit(hp: 5);

      final engine =
          BattleEngine(
              skillDefinitions: _testSkillDefs,
              playerUnits: [player],
              enemyUnits: [enemy],
              effectSystem: EffectSystem(),
              random: Random(42),
            )
            ..startBattle()
            ..executePlayerAction(
              basicAttackActionById(player.id, targetId: enemy.id),
            );

      final avatar = createAvatar(hp: 1000, strength: 100, armor: 50);
      final boss = createBoss(hp: 30, armor: 0, strength: 5);

      final result = engine.executeBossPhase(avatar: avatar, boss: boss);

      expect(result.outcome!.result, BattleResult.victory);
      expect(engine.state.phase, BattlePhase.victory);
    });

    test('boss defeat when avatar HP reaches 0', () {
      final player = createPlayerUnit(speed: 20, strength: 200);
      final enemy = createEnemyUnit(hp: 5);

      final engine =
          BattleEngine(
              skillDefinitions: _testSkillDefs,
              playerUnits: [player],
              enemyUnits: [enemy],
              effectSystem: EffectSystem(),
              random: Random(42),
            )
            ..startBattle()
            ..executePlayerAction(
              basicAttackActionById(player.id, targetId: enemy.id),
            );

      final avatar = createAvatar(hp: 10, strength: 1, armor: 0);
      final boss = createBoss(hp: 1000, armor: 50, strength: 100);

      final result = engine.executeBossPhase(avatar: avatar, boss: boss);

      expect(result.outcome!.result, BattleResult.defeat);
      expect(engine.state.phase, BattlePhase.defeat);
    });

    test('boss auto-battle emits alternating DamageDealt events', () {
      final player = createPlayerUnit(speed: 20, strength: 200);
      final enemy = createEnemyUnit(hp: 5);

      final engine =
          BattleEngine(
              skillDefinitions: _testSkillDefs,
              playerUnits: [player],
              enemyUnits: [enemy],
              effectSystem: EffectSystem(),
              random: Random(42),
            )
            ..startBattle()
            ..executePlayerAction(
              basicAttackActionById(player.id, targetId: enemy.id),
            );

      final avatar = createAvatar(strength: 15);
      final boss = createBoss(hp: 80, armor: 0, strength: 10);

      final result = engine.executeBossPhase(avatar: avatar, boss: boss);
      final damageEvents = eventsOfType<DamageDealt>(result.events);

      expect(damageEvents, isNotEmpty);
      expect(damageEvents.first.attackerId, 'avatar');
      expect(damageEvents.first.targetId, 'boss');

      if (damageEvents.length >= 2) {
        expect(damageEvents[1].attackerId, 'boss');
        expect(damageEvents[1].targetId, 'avatar');
      }
    });
  });

  group('determinism', () {
    test('same inputs and seed produce identical event lists', () {
      List<BattleEvent> runBattle(int seed) {
        _idCounter = 0;
        final player = createPlayerUnit(
          id: 'player',
          speed: 15,
          strength: 12,
          hp: 80,
        );
        final enemy = createEnemyUnit(
          id: 'enemy',
          speed: 10,
          hp: 60,
        );

        final engine = BattleEngine(
          skillDefinitions: _testSkillDefs,
          playerUnits: [player],
          enemyUnits: [enemy],
          effectSystem: EffectSystem(),
          random: Random(seed),
        );

        final allEvents = <BattleEvent>[];
        var result = engine.startBattle();
        allEvents.addAll(result.events);

        var turns = 0;
        while (!result.battleEnded) {
          if (engine.state.phase == BattlePhase.awaitingAction) {
            result = engine.executePlayerAction(
              basicAttackActionById(
                engine.state.activeUnit!.id,
                targetId: engine.state.aliveEnemyUnits.first.id,
              ),
            );
            allEvents.addAll(result.events);
          }
          turns++;
          if (turns > 50) break;
        }
        return allEvents;
      }

      final events1 = runBattle(42);
      final events2 = runBattle(42);

      expect(events1.length, events2.length);

      for (var i = 0; i < events1.length; i++) {
        expect(
          events1[i].runtimeType,
          events2[i].runtimeType,
          reason: 'Event $i type mismatch',
        );

        if (events1[i] is DamageDealt && events2[i] is DamageDealt) {
          final e1 = events1[i] as DamageDealt;
          final e2 = events2[i] as DamageDealt;
          expect(e1.damage, e2.damage, reason: 'Damage mismatch at event $i');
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
    });
  });

  group('event ordering', () {
    test('events follow correct chronological order', () {
      final player = createPlayerUnit(
        id: 'player',
        speed: 20,
        strength: 5,
        hp: 500,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        strength: 3,
        hp: 500,
      );

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      );

      final startResult = engine.startBattle();

      expect(startResult.events.first, isA<TurnStarted>());

      final actionResult = engine.executePlayerAction(
        basicAttackActionById(player.id, targetId: enemy.id),
      );

      // basic attack emits SkillUsed for the 0-cost basic skill, then DamageDealt.
      expect(actionResult.events.first, isA<SkillUsed>());
      final firstSkill = actionResult.events.first as SkillUsed;
      expect(firstSkill.casterId, 'player');

      final firstDamage = actionResult.events.whereType<DamageDealt>().first;
      expect(firstDamage.attackerId, 'player');
    });
  });

  group('snapshot isolation', () {
    test('TurnResult state is isolated from subsequent engine mutations', () {
      final player = createPlayerUnit(
        id: 'player',
        speed: 20,
        strength: 5,
        hp: 500,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        strength: 3,
        hp: 500,
      );

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      );

      final result1 = engine.startBattle();

      final snapshotEnemy1 = result1.newState.enemyUnits.first;
      final hpAfterStart = snapshotEnemy1.currentHp;

      final result2 = engine.executePlayerAction(
        basicAttackActionById(player.id, targetId: enemy.id),
      );

      expect(snapshotEnemy1.currentHp, hpAfterStart);

      final snapshotEnemy2 = result2.newState.enemyUnits.first;
      expect(snapshotEnemy2.currentHp, lessThan(hpAfterStart));
    });

    test('immutability ensures each TurnResult has independent state', () {
      final player = createPlayerUnit(
        id: 'player',
        speed: 20,
        strength: 5,
        hp: 500,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        strength: 3,
        hp: 500,
      );

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      );

      final result1 = engine.startBattle();
      final result2 = engine.executePlayerAction(
        basicAttackActionById('player', targetId: 'enemy'),
      );

      final enemy1 = result1.newState.units['enemy']!;
      final enemy2 = result2.newState.units['enemy']!;

      expect(enemy2.currentHp, lessThan(enemy1.currentHp));

      expect(identical(enemy1, enemy2), isFalse);
    });
  });

  group('swap action', () {
    test('emits PositionSwapped with correct IDs and positions', () {
      final frontPlayer = createPlayerUnit(
        id: 'front',
        speed: 20,
        hp: 500,
      );
      final middlePlayer = createPlayerUnit(
        id: 'middle',
        speed: 15,
        hp: 500,
        position: FormationPosition.middle,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        strength: 3,
        hp: 500,
      );

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [frontPlayer, middlePlayer],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();

      final result = engine.executePlayerAction(
        const BattleAction(
          sourceId: 'front',
          type: ActionType.swap,
          targetId: 'middle',
        ),
      );

      final swapEvents = eventsOfType<PositionSwapped>(result.events);
      expect(swapEvents, hasLength(1));
      expect(swapEvents.first.unitId, 'front');
      expect(swapEvents.first.targetId, 'middle');
      expect(swapEvents.first.unitNewPosition, FormationPosition.middle);
      expect(swapEvents.first.targetNewPosition, FormationPosition.front);
    });

    test('engine state reflects swapped positions after action', () {
      final frontPlayer = createPlayerUnit(
        id: 'front',
        speed: 20,
        hp: 500,
      );
      final middlePlayer = createPlayerUnit(
        id: 'middle',
        speed: 15,
        hp: 500,
        position: FormationPosition.middle,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        strength: 3,
        hp: 500,
      );

      final engine =
          BattleEngine(
              skillDefinitions: _testSkillDefs,
              playerUnits: [frontPlayer, middlePlayer],
              enemyUnits: [enemy],
              effectSystem: EffectSystem(),
              random: Random(42),
            )
            ..startBattle()
            ..executePlayerAction(
              const BattleAction(
                sourceId: 'front',
                type: ActionType.swap,
                targetId: 'middle',
              ),
            );

      expect(engine.state.units['front']!.position, FormationPosition.middle);
      expect(engine.state.units['middle']!.position, FormationPosition.front);
    });

    test('swap produces only PositionSwapped event (no DamageDealt)', () {
      final frontPlayer = createPlayerUnit(
        id: 'front',
        speed: 30,
        hp: 500,
      );
      final middlePlayer = createPlayerUnit(
        id: 'middle',
        speed: 25,
        hp: 500,
        position: FormationPosition.middle,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        speed: 1,
        strength: 3,
        hp: 500,
      );

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [frontPlayer, middlePlayer],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();

      final result = engine.executePlayerAction(
        const BattleAction(
          sourceId: 'front',
          type: ActionType.swap,
          targetId: 'middle',
        ),
      );

      // the swap itself produces PositionSwapped, not DamageDealt.
      final swapperDamage = eventsOfType<DamageDealt>(
        result.events,
      ).where((e) => e.attackerId == 'front');
      expect(swapperDamage, isEmpty);
    });

    test('unit HP and stats preserved after swap', () {
      final frontPlayer = createPlayerUnit(
        id: 'front',
        speed: 20,
        hp: 75,
        strength: 12,
      );
      final middlePlayer = createPlayerUnit(
        id: 'middle',
        speed: 15,
        hp: 60,
        strength: 8,
        position: FormationPosition.middle,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        strength: 3,
        hp: 500,
      );

      final engine =
          BattleEngine(
              skillDefinitions: _testSkillDefs,
              playerUnits: [frontPlayer, middlePlayer],
              enemyUnits: [enemy],
              effectSystem: EffectSystem(),
              random: Random(42),
            )
            ..startBattle()
            ..executePlayerAction(
              const BattleAction(
                sourceId: 'front',
                type: ActionType.swap,
                targetId: 'middle',
              ),
            );

      final updatedFront = engine.state.units['front']!;
      final updatedMiddle = engine.state.units['middle']!;

      expect(updatedFront.currentHp, 75);
      expect(updatedMiddle.currentHp, 60);

      expect(updatedFront.baseStats.strength, 12);
      expect(updatedMiddle.baseStats.strength, 8);
    });

    test('swap ends the turn - next unit acts after swap', () {
      final frontPlayer = createPlayerUnit(
        id: 'front',
        speed: 30,
        hp: 500,
      );
      final middlePlayer = createPlayerUnit(
        id: 'middle',
        speed: 25,
        hp: 500,
        position: FormationPosition.middle,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        speed: 1,
        strength: 3,
        hp: 500,
      );

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [frontPlayer, middlePlayer],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();
      expect(engine.state.activeUnit?.id, 'front');

      engine.executePlayerAction(
        const BattleAction(
          sourceId: 'front',
          type: ActionType.swap,
          targetId: 'middle',
        ),
      );

      expect(engine.state.phase, BattlePhase.awaitingAction);
      expect(engine.state.activeUnit?.id, 'middle');
    });

    test('full battle with swap + attacks works end-to-end', () {
      final frontPlayer = createPlayerUnit(
        id: 'front',
        speed: 20,
        strength: 15,
        hp: 200,
      );
      final middlePlayer = createPlayerUnit(
        id: 'middle',
        speed: 15,
        strength: 12,
        hp: 200,
        position: FormationPosition.middle,
      );
      final enemy = createEnemyUnit(
        id: 'enemy',
        strength: 5,
      );

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [frontPlayer, middlePlayer],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      );

      var result = engine.startBattle();
      var turns = 0;

      if (engine.state.phase == BattlePhase.awaitingAction) {
        result = engine.executePlayerAction(
          const BattleAction(
            sourceId: 'front',
            type: ActionType.swap,
            targetId: 'middle',
          ),
        );
        turns++;
      }

      while (!result.battleEnded) {
        if (engine.state.phase == BattlePhase.awaitingAction) {
          result = engine.executePlayerAction(
            basicAttackActionById(
              engine.state.activeUnit!.id,
              targetId: engine.state.aliveEnemyUnits.first.id,
            ),
          );
          turns++;
        }
        if (turns > 50) break;
      }

      expect(result.battleEnded, isTrue);
      expect(result.outcome, isNotNull);
    });
  });

  group('integration', () {
    test('full 3v3 battle to completion', () {
      final knight = createPlayerUnit(
        id: 'knight',
        speed: 8,
        strength: 12,
        hp: 120,
        armor: 10,
      );
      final mage = createPlayerUnit(
        id: 'mage',
        speed: 12,
        strength: 5,
        intelligence: 15,
        hp: 60,
        position: FormationPosition.middle,
      );
      final healer = createPlayerUnit(
        id: 'healer',
        strength: 4,
        hp: 70,
        position: FormationPosition.back,
      );

      final enemyKnight = createEnemyUnit(
        id: 'e_knight',
        speed: 7,
        strength: 10,
        hp: 80,
        armor: 8,
      );
      final enemyMage = createEnemyUnit(
        id: 'e_mage',
        speed: 11,
        strength: 4,
        intelligence: 12,
        position: FormationPosition.middle,
      );
      final enemyFlying = createEnemyUnit(
        id: 'e_flying',
        speed: 15,
        strength: 6,
        hp: 40,
        position: FormationPosition.back,
      );

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [knight, mage, healer],
        enemyUnits: [enemyKnight, enemyMage, enemyFlying],
        effectSystem: EffectSystem(),
        random: Random(42),
      );

      var result = engine.startBattle();
      var playerTurns = 0;

      while (!result.battleEnded) {
        if (engine.state.phase == BattlePhase.awaitingAction) {
          final activeUnit = engine.state.activeUnit!;
          final targets = engine.state.aliveEnemyUnits;
          if (targets.isEmpty) break;

          result = engine.executePlayerAction(
            basicAttackActionById(activeUnit.id, targetId: targets.first.id),
          );
          playerTurns++;
        }
        if (playerTurns > 100) break;
      }

      expect(result.battleEnded, isTrue);
      expect(result.outcome, isNotNull);
    });
  });

  group('Charge system', () {
    test('player starts with startingCharges', () {
      final player = createPlayerUnit();
      expect(player.currentCharges, BattleConstants.startingCharges);
    });

    test('+1 charge on turn start for player', () {
      final player = createPlayerUnit(speed: 20);
      final enemy = createEnemyUnit(speed: 1, hp: 500);

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      );

      final result = engine.startBattle();

      final chargeEvents = eventsOfType<ChargesChanged>(result.events);
      final turnStartCharge = chargeEvents.where(
        (e) =>
            e.unitId == player.id &&
            e.change == BattleConstants.turnStartChargeGain,
      );
      expect(turnStartCharge, isNotEmpty);
    });

    test('+1 charge after basic attack for player', () {
      final player = createPlayerUnit(speed: 20);
      final enemy = createEnemyUnit(speed: 1, hp: 500);

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();

      final result = engine.executePlayerAction(
        basicAttackActionById(player.id, targetId: enemy.id),
      );

      final chargeEvents = eventsOfType<ChargesChanged>(result.events);
      final attackCharge = chargeEvents.where(
        (e) =>
            e.unitId == player.id &&
            e.change == BattleConstants.actionChargeGain,
      );
      expect(attackCharge, isNotEmpty);
    });

    test('charges capped at maxCharges', () {
      final player = createPlayerUnit(
        speed: 20,
        currentCharges: BattleConstants.maxCharges,
      );
      final enemy = createEnemyUnit(speed: 1, hp: 500);

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();

      final playerUnit = engine.state.units[player.id]!;
      expect(playerUnit.currentCharges, BattleConstants.maxCharges);
    });

    test('enemies stay at 0 charges', () {
      final player = createPlayerUnit(speed: 1);
      final enemy = createEnemyUnit(speed: 20, hp: 500);

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();

      final enemyUnit = engine.state.units[enemy.id]!;
      expect(enemyUnit.currentCharges, 0);
    });
  });

  group('Soul Siphon (healsCaster)', () {
    test('deals damage to enemy target AND heals the caster', () {
      final player = createPlayerUnit(
        id: 'player',
        speed: 30,
        hp: 500,
      );

      final soulSiphonId = SkillRegistry.monsterSoulSiphon.id;

      const enemyStats = BattleCombatStats(
        armor: 5,
        strength: 10,
        intelligence: 20,
        speed: 20,
        luck: 0,
        vitality: 80,
      );
      final enemy = BattleUnit(
        id: 'enemy',
        name: 'Lich',
        imagePath: 'test.png',
        side: BattleUnitSide.enemy,
        sourceType: BattleUnitType.monster,
        baseStats: enemyStats,
        combatSheet: _combatSheetService.derive(
          baseline: _defaultBaseline,
          identityAttributes: enemyStats,
        ),
        currentHp: 400,
        maxHp: 800,
        position: FormationPosition.front,
        classAttackConfig: const ClassAttackConfig(),
        aiStrategy: _SkillUsingAI(soulSiphonId),
        skillIds: [soulSiphonId],
        skillCooldownTurns: {soulSiphonId: 0},
      );

      final engine = BattleEngine(
        playerUnits: [player],
        enemyUnits: [enemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
      )..startBattle();

      final result = engine.executePlayerAction(
        basicAttackActionById(player.id, targetId: enemy.id),
      );

      final skillUsedEvents = eventsOfType<SkillUsed>(
        result.events,
      ).where((e) => e.casterId == 'enemy').toList();
      expect(skillUsedEvents, hasLength(1));
      expect(skillUsedEvents.first.skillId, soulSiphonId);

      final damageEvents = eventsOfType<DamageDealt>(result.events)
          .where(
            (e) => e.attackerId == 'enemy' && e.targetId == 'player',
          )
          .toList();
      expect(damageEvents, isNotEmpty);

      final healEvents = eventsOfType<HealingApplied>(
        result.events,
      ).where((e) => e.targetId == 'enemy').toList();
      expect(healEvents, hasLength(1));
      expect(healEvents.first.healerId, 'enemy');

      final playerHealEvents = eventsOfType<HealingApplied>(
        result.events,
      ).where((e) => e.targetId == 'player').toList();
      expect(playerHealEvents, isEmpty);
    });
  });

  group('vitality maxHp recalculation', () {
    const vitalityBuffSkillId = 'vitality_buff';
    const vitalityBuffSkill = SkillDefinition(
      id: vitalityBuffSkillId,
      name: 'Fortitude',
      description: 'Increases max HP by 50%.',
      imagePath: 'test.png',
      targetScope: TargetScope.singleAlly,
      cooldownTurns: 3,
      effects: [
        ApplyStatus(
          effectId: 'fortitude',
          category: EffectCategory.buff,
          duration: 2,
          statTarget: StatType.vitality,
          modType: ModifierType.percent,
          magnitude: 0.50,
        ),
      ],
    );

    test(
      'applying vitality buff scales maxHp and currentHp proportionally',
      () {
        final player = createPlayerUnit(
          id: 'player',
          speed: 30,
          hp: 500,
        );

        final enemy = createEnemyUnit(
          id: 'enemy',
          speed: 20,
          hp: 500,
          aiStrategy: _AllySkillUsingAI(vitalityBuffSkillId),
          skillIds: [vitalityBuffSkillId],
        );

        final engine = BattleEngine(
          playerUnits: [player],
          enemyUnits: [enemy],
          effectSystem: EffectSystem(),
          random: Random(42),
          skillDefinitions: {
            ..._testSkillDefs,
            vitalityBuffSkillId: vitalityBuffSkill,
          },
        )..startBattle();

        final result = engine.executePlayerAction(
          basicAttackActionById(player.id, targetId: enemy.id),
        );

        final effectApplied = eventsOfType<EffectApplied>(
          result.events,
        ).where((e) => e.effectId == 'fortitude');
        expect(effectApplied, isNotEmpty);

        final enemyAfter = result.newState.units['enemy']!;
        final baseMaxHp = enemyAfter.combatSheet.maxHp;
        final expectedMaxHp = (baseMaxHp * 1.50).round();
        expect(enemyAfter.maxHp, expectedMaxHp);

        expect(enemyAfter.currentHp, lessThanOrEqualTo(enemyAfter.maxHp));
      },
    );

    test('dead unit stays at 0 currentHp after vitality recalculation', () {
      final player = createPlayerUnit(
        id: 'player',
        speed: 30,
        strength: 99,
        hp: 500,
      );

      final weakEnemy = createEnemyUnit(
        id: 'weak_enemy',
        speed: 10,
        hp: 1,
        strength: 1,
      );
      final strongEnemy = createEnemyUnit(
        id: 'strong_enemy',
        speed: 15,
        hp: 500,
        position: FormationPosition.middle,
        aiStrategy: _AllySkillUsingAI(vitalityBuffSkillId),
        skillIds: [vitalityBuffSkillId],
      );

      final engine = BattleEngine(
        playerUnits: [player],
        enemyUnits: [weakEnemy, strongEnemy],
        effectSystem: EffectSystem(),
        random: Random(42),
        skillDefinitions: {
          ..._testSkillDefs,
          vitalityBuffSkillId: vitalityBuffSkill,
        },
      )..startBattle();

      final result = engine.executePlayerAction(
        basicAttackActionById(player.id, targetId: weakEnemy.id),
      );

      final deadUnit = result.newState.units['weak_enemy']!;
      expect(deadUnit.currentHp, 0);
      expect(deadUnit.isAlive, isFalse);
    });
  });

  group('getValidTargets', () {
    late BattleEngine engine;
    late BattleUnit frontPlayer;
    late BattleUnit backPlayer;
    late BattleUnit frontEnemy;
    late BattleUnit backEnemy;

    setUp(() {
      frontPlayer = createPlayerUnit(
        id: 'p_front',
        speed: 100,
      );
      backPlayer = createPlayerUnit(
        id: 'p_back',
        position: FormationPosition.back,
        speed: 5,
      );
      frontEnemy = createEnemyUnit(
        id: 'e_front',
        speed: 1,
      );
      backEnemy = createEnemyUnit(
        id: 'e_back',
        position: FormationPosition.back,
        speed: 1,
      );

      engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [frontPlayer, backPlayer],
        enemyUnits: [frontEnemy, backEnemy],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();
      expect(engine.state.phase, BattlePhase.awaitingAction);
      expect(engine.state.activeUnit?.id, frontPlayer.id);
    });

    test('selfOnly returns only the active unit', () {
      final targets = engine.getValidTargets(TargetScope.selfOnly);

      expect(targets, hasLength(1));
      expect(targets.first.id, frontPlayer.id);
    });

    test('allEnemies returns all alive enemies', () {
      final targets = engine.getValidTargets(TargetScope.allEnemies);

      expect(targets, hasLength(2));
      expect(targets.map((u) => u.id), containsAll(['e_front', 'e_back']));
    });

    test('allAllies returns all alive player units', () {
      final targets = engine.getValidTargets(TargetScope.allAllies);

      expect(targets, hasLength(2));
      expect(targets.map((u) => u.id), containsAll(['p_front', 'p_back']));
    });

    test('singleFrontOnly returns only front-position enemies', () {
      final targets = engine.getValidTargets(TargetScope.singleFrontOnly);

      expect(targets, hasLength(1));
      expect(targets.first.id, frontEnemy.id);
    });

    test('singleAny returns all alive enemies', () {
      final targets = engine.getValidTargets(TargetScope.singleAny);

      expect(targets, hasLength(2));
    });

    test('singleAlly returns all allies including the active unit', () {
      final targets = engine.getValidTargets(TargetScope.singleAlly);

      expect(targets, hasLength(2));
      expect(targets.map((u) => u.id), containsAll(['p_front', 'p_back']));
    });

    test('returns empty list when no active unit', () {
      final freshEngine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [createPlayerUnit()],
        enemyUnits: [createEnemyUnit()],
        effectSystem: EffectSystem(),
      );

      expect(freshEngine.getValidTargets(TargetScope.allEnemies), isEmpty);
    });
  });

  group('getValidSwapTargets', () {
    test('returns allies in adjacent positions', () {
      final front = createPlayerUnit(
        id: 'p_front',
        speed: 100,
      );
      final mid = createPlayerUnit(
        id: 'p_mid',
        position: FormationPosition.middle,
        speed: 5,
      );
      final back = createPlayerUnit(
        id: 'p_back',
        position: FormationPosition.back,
        speed: 5,
      );

      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [front, mid, back],
        enemyUnits: [createEnemyUnit(speed: 1)],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();

      final targets = engine.getValidSwapTargets();
      expect(targets.map((u) => u.id), contains('p_mid'));
      expect(targets.map((u) => u.id), isNot(contains('p_back')));
    });

    test('returns empty list when no active unit', () {
      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [createPlayerUnit()],
        enemyUnits: [createEnemyUnit()],
        effectSystem: EffectSystem(),
      );

      expect(engine.getValidSwapTargets(), isEmpty);
    });
  });

  group('canCastSkill', () {
    test('returns true for skill that costs no charges', () {
      final player = createPlayerUnit(speed: 100, currentCharges: 0);
      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [createEnemyUnit(speed: 1)],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();

      const freeSkill = SkillDefinition(
        id: 'free_skill',
        name: 'Free',
        description: 'Test skill',
        imagePath: 'test.png',
        targetScope: TargetScope.selfOnly,
        effects: [],
      );

      expect(engine.canCastSkill(freeSkill), isTrue);
    });

    test('returns true when unit has enough charges', () {
      final player = createPlayerUnit(speed: 100, currentCharges: 3);
      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [createEnemyUnit(speed: 1)],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();

      const costlySkill = SkillDefinition(
        id: 'costly_skill',
        name: 'Costly',
        description: 'Test skill',
        imagePath: 'test.png',
        targetScope: TargetScope.singleAny,
        chargeCost: 2,
        effects: [],
      );

      expect(engine.canCastSkill(costlySkill), isTrue);
    });

    test('returns false when unit lacks charges', () {
      final player = createPlayerUnit(speed: 100, currentCharges: 1);
      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [player],
        enemyUnits: [createEnemyUnit(speed: 1)],
        effectSystem: EffectSystem(),
        random: Random(42),
      )..startBattle();

      const expensiveSkill = SkillDefinition(
        id: 'expensive_skill',
        name: 'Expensive',
        description: 'Test skill',
        imagePath: 'test.png',
        targetScope: TargetScope.singleAny,
        chargeCost: 3,
        effects: [],
      );

      expect(engine.canCastSkill(expensiveSkill), isFalse);
    });

    test('returns false when no active unit', () {
      final engine = BattleEngine(
        skillDefinitions: _testSkillDefs,
        playerUnits: [createPlayerUnit()],
        enemyUnits: [createEnemyUnit()],
        effectSystem: EffectSystem(),
      );

      const skill = SkillDefinition(
        id: 'test',
        name: 'Test',
        description: 'Test skill',
        imagePath: 'test.png',
        targetScope: TargetScope.selfOnly,
        effects: [],
      );

      expect(engine.canCastSkill(skill), isFalse);
    });
  });

  group('ForcePositionSwap (Unwilling Pull)', () {
    test('swaps target with front unit and emits PositionSwapped', () {
      final knight = createPlayerUnit(
        id: 'knight',
        hp: 200,
        armor: 30,
        speed: 1,
      );
      final healer = createPlayerUnit(
        id: 'healer',
        hp: 80,
        armor: 5,
        speed: 1,
        position: FormationPosition.back,
      );
      final monster = createEnemyUnit(
        id: 'monster',
        hp: 500,
        speed: 100,
        aiStrategy: _TargetedSkillAI(
          skillId: SkillRegistry.monsterUnwillingPull.id,
          targetId: 'healer',
        ),
        skillIds: [
          SkillRegistry.monsterBaseBrawlerStrike.id,
          SkillRegistry.monsterUnwillingPull.id,
        ],
      );

      final engine = BattleEngine(
        playerUnits: [knight, healer],
        enemyUnits: [monster],
        effectSystem: EffectSystem(),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
        random: Random(42),
      );
      final result = engine.startBattle();

      final swapEvents = eventsOfType<PositionSwapped>(result.events);
      expect(swapEvents, hasLength(1));
      expect(swapEvents.first.unitId, 'healer');
      expect(swapEvents.first.targetId, 'knight');
      expect(swapEvents.first.unitNewPosition, FormationPosition.front);
      expect(swapEvents.first.targetNewPosition, FormationPosition.back);

      expect(engine.state.units['healer']!.position, FormationPosition.front);
      expect(engine.state.units['knight']!.position, FormationPosition.back);
    });

    test('no-ops when target is already in front', () {
      final soloUnit = createPlayerUnit(
        id: 'solo',
        hp: 200,
        speed: 1,
      );
      final monster = createEnemyUnit(
        id: 'monster',
        hp: 500,
        speed: 100,
        aiStrategy: _TargetedSkillAI(
          skillId: SkillRegistry.monsterUnwillingPull.id,
          targetId: 'solo',
        ),
        skillIds: [
          SkillRegistry.monsterBaseBrawlerStrike.id,
          SkillRegistry.monsterUnwillingPull.id,
        ],
      );

      final engine = BattleEngine(
        playerUnits: [soloUnit],
        enemyUnits: [monster],
        effectSystem: EffectSystem(),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
        random: Random(42),
      );
      final result = engine.startBattle();

      final swapEvents = eventsOfType<PositionSwapped>(result.events);
      expect(swapEvents, isEmpty);

      expect(engine.state.units['solo']!.position, FormationPosition.front);
    });

    test('swaps middle unit to front with 2 alive units', () {
      final front = createPlayerUnit(
        id: 'front',
        hp: 200,
        armor: 30,
        speed: 1,
      );
      final middle = createPlayerUnit(
        id: 'middle',
        hp: 80,
        armor: 5,
        speed: 1,
        position: FormationPosition.middle,
      );
      final monster = createEnemyUnit(
        id: 'monster',
        hp: 500,
        speed: 100,
        aiStrategy: _TargetedSkillAI(
          skillId: SkillRegistry.monsterUnwillingPull.id,
          targetId: 'middle',
        ),
        skillIds: [
          SkillRegistry.monsterBaseBrawlerStrike.id,
          SkillRegistry.monsterUnwillingPull.id,
        ],
      );

      final engine = BattleEngine(
        playerUnits: [front, middle],
        enemyUnits: [monster],
        effectSystem: EffectSystem(),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
        random: Random(42),
      );
      final result = engine.startBattle();

      final swapEvents = eventsOfType<PositionSwapped>(result.events);
      expect(swapEvents, hasLength(1));
      expect(swapEvents.first.unitNewPosition, FormationPosition.front);
      expect(swapEvents.first.targetNewPosition, FormationPosition.middle);

      expect(engine.state.units['middle']!.position, FormationPosition.front);
      expect(engine.state.units['front']!.position, FormationPosition.middle);
    });

    test('cooldown is set after use', () {
      final knight = createPlayerUnit(
        id: 'knight',
        hp: 500,
        armor: 30,
        speed: 1,
      );
      final healer = createPlayerUnit(
        id: 'healer',
        hp: 500,
        armor: 5,
        speed: 1,
        position: FormationPosition.back,
      );
      final monster = createEnemyUnit(
        id: 'monster',
        hp: 500,
        speed: 100,
        aiStrategy: _TargetedSkillAI(
          skillId: SkillRegistry.monsterUnwillingPull.id,
          targetId: 'healer',
        ),
        skillIds: [
          SkillRegistry.monsterBaseBrawlerStrike.id,
          SkillRegistry.monsterUnwillingPull.id,
        ],
      );

      final engine = BattleEngine(
        playerUnits: [knight, healer],
        enemyUnits: [monster],
        effectSystem: EffectSystem(),
        skillDefinitions: {..._testSkillDefs, ...SkillRegistry.all},
        random: Random(42),
      )..startBattle();

      // engine keeps advancing turns after the monster acts, so the cooldown
      // may have ticked once by the time we inspect state.
      final monsterUnit = engine.state.units['monster']!;
      final cooldown =
          monsterUnit.skillCooldownTurns[SkillRegistry.monsterUnwillingPull.id];
      expect(cooldown, isNotNull);
      expect(cooldown, greaterThan(0));
    });
  });
}
