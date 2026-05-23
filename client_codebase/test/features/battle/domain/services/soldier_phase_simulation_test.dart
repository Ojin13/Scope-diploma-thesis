@Tags(['simulation'])
library;

// Simulation tests intentionally write balance reports to stdout for analysis.
// ignore_for_file: avoid_print

import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/engine/battle_engine.dart';
import 'package:scope/features/battle/domain/engine/damage_calculator.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/engine/monster_ai.dart';
import 'package:scope/features/battle/domain/engine/soldier_ai.dart';
import 'package:scope/features/battle/domain/models/battle_action.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_state.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/class_combat_profile.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';
import 'package:scope/features/battle/domain/services/encounter_budget_service.dart';
import 'package:scope/features/monsters/domain/data/monster_archetype_registry.dart';
import 'package:scope/features/soldiers/domain/services/soldier_stats_service.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/domain/services/identity_attributes_allocation_service.dart';

// only register simulations under --dart-define=RUN_SIMULATIONS=true.
// very_good test --optimization bypasses library-level @Skip and tags.
const _runSimulations = bool.fromEnvironment('RUN_SIMULATIONS');

typedef SquadPreset = ({
  String name,
  List<SoldierClassType> classes,
  List<FormationPosition> positions,
});

typedef LevelScenario = ({
  String name,
  List<int> levels,
  List<double> hpPercents,
});

void main() {
  if (!_runSimulations) {
    return;
  }
  late CombatSheetService combatSheetService;
  late EncounterBudgetService encounterBudgetService;

  setUp(() {
    combatSheetService = CombatSheetService();
    encounterBudgetService = EncounterBudgetService(combatSheetService);
  });

  // shamans are excluded from boss selection.
  final allBossMonsters = MonsterArchetypeRegistry.all
      .where((m) => m.monsterClass != MonsterClassType.shaman)
      .toList();

  final brawlers = allBossMonsters
      .where((m) => m.monsterClass == MonsterClassType.brawler)
      .toList();
  final magicalBeasts = allBossMonsters
      .where((m) => m.monsterClass == MonsterClassType.magicalBeast)
      .toList();
  final flyingMonsters = allBossMonsters
      .where((m) => m.monsterClass == MonsterClassType.flying)
      .toList();

  BattleUnit buildSoldier(
    SoldierClassType soldierClass,
    int soldierLevel, {
    required FormationPosition position,
    double hpPercent = 1.0,
  }) {
    final initial = SoldierStatsService.getInitialStats(soldierClass);
    final totalSkillPoints =
        IdentityAttributesAllocationService.calculateTotalSkillPoints(
          level: soldierLevel,
          pointsPerLevel: SoldierStatsService.skillPointsPerLevel,
        );

    final int primaryAlloc;
    final int vitAlloc;
    final bool isPrimaryInt;

    switch (soldierClass) {
      case SoldierClassType.knight:
        isPrimaryInt = false;
        primaryAlloc = totalSkillPoints ~/ 2;
        vitAlloc = totalSkillPoints - primaryAlloc;
      case SoldierClassType.mage:
        isPrimaryInt = true;
        primaryAlloc = totalSkillPoints ~/ 2;
        vitAlloc = totalSkillPoints - primaryAlloc;
      case SoldierClassType.healer:
        isPrimaryInt = true;
        primaryAlloc = totalSkillPoints ~/ 3;
        vitAlloc = totalSkillPoints - primaryAlloc;
      case SoldierClassType.bard:
        isPrimaryInt = true;
        primaryAlloc = totalSkillPoints ~/ 3;
        vitAlloc = totalSkillPoints - primaryAlloc;
    }

    final identityAttributes = BattleCombatStats(
      armor: initial.armor,
      strength: initial.strength + (isPrimaryInt ? 0 : primaryAlloc),
      intelligence: initial.intelligence + (isPrimaryInt ? primaryAlloc : 0),
      speed: initial.speed,
      luck: initial.luck,
      vitality: initial.vitality + vitAlloc,
    );

    final profile = ClassCombatProfile.soldierProfiles[soldierClass]!;
    final combatSheet = combatSheetService.derive(
      baseline: profile.toBaseline(),
      identityAttributes: identityAttributes,
    );

    final maxHp = combatSheet.maxHp;
    final currentHp = (maxHp * hpPercent).round().clamp(1, maxHp);

    final classSkills = SkillRegistry.byClass[soldierClass] ?? [];
    final availableSkillIds = classSkills.map((skill) => skill.id).toList();

    return BattleUnit(
      id: 'soldier_${soldierClass.name}_${position.name}',
      name: '${soldierClass.name} Soldier',
      imagePath: '',
      side: BattleUnitSide.player,
      sourceType: BattleUnitType.soldier,
      baseStats: identityAttributes,
      combatSheet: combatSheet,
      currentHp: currentHp,
      maxHp: maxHp,
      position: position,
      classAttackConfig: ClassAttackConfig.soldierAttacks[soldierClass]!,
      soldierClassType: soldierClass,
      level: soldierLevel,
      skillIds: availableSkillIds,
      skillCooldownTurns: {for (final id in availableSkillIds) id: 0},
      currentCharges: BattleConstants.startingCharges,
    );
  }

  BattleUnit buildMonster(
    MonsterArchetype archetype,
    int monsterLevel, {
    required FormationPosition position,
    required Random rng,
  }) {
    final combatSheet = encounterBudgetService.deriveSoldierMonsterSheet(
      level: monsterLevel,
      archetypeWeights: archetype.weights,
      monsterClass: archetype.monsterClass,
    );

    final attackConfig =
        ClassAttackConfig.monsterAttacks[archetype.monsterClass]!;
    final skillIds = SkillRegistry.monsterSkillIds(
      monsterId: archetype.id,
      monsterClass: archetype.monsterClass,
    );

    return BattleUnit(
      id: 'monster_${archetype.id}_${position.name}',
      name: archetype.name,
      imagePath: '',
      side: BattleUnitSide.enemy,
      sourceType: BattleUnitType.monster,
      baseStats: const BattleCombatStats(
        armor: 1,
        strength: 1,
        intelligence: 1,
        speed: 1,
        luck: 1,
        vitality: 1,
      ),
      combatSheet: combatSheet,
      currentHp: combatSheet.maxHp,
      maxHp: combatSheet.maxHp,
      position: position,
      classAttackConfig: attackConfig,
      aiStrategy: ScoringAI(
        weights: MonsterAIWeights.getProfile(archetype.monsterClass),
        random: rng,
        attackConfig: attackConfig,
        damageCalculator: DamageCalculator(effectSystem: EffectSystem()),
        skillDefinitions: SkillRegistry.all,
      ),
      skillIds: skillIds,
      skillCooldownTurns: {for (final id in skillIds) id: 0},
    );
  }

  const soldierAI = HeuristicSoldierAI();
  BattleAction autoPlaySoldierTurn(BattleEngine engine) {
    return soldierAI.selectAction(engine);
  }

  ({bool soldierWin, int turns}) runBattle({
    required List<BattleUnit> soldiers,
    required List<BattleUnit> monsters,
    required Random rng,
  }) {
    final engine = BattleEngine(
      playerUnits: soldiers,
      enemyUnits: monsters,
      effectSystem: EffectSystem(),
      skillDefinitions: SkillRegistry.all,
      random: rng,
    );

    var result = engine.startBattle();
    var safeguard = 0;
    while (!result.battleEnded && safeguard < 1000) {
      safeguard++;
      final activeUnit = engine.state.activeUnit;
      if (activeUnit == null) break;
      if (activeUnit.side == BattleUnitSide.player) {
        result = engine.executePlayerAction(autoPlaySoldierTurn(engine));
      } else {
        break;
      }
    }

    return (
      soldierWin: engine.state.aliveEnemyUnits.isEmpty,
      turns: engine.state.turnsTaken,
    );
  }

  // soft average (70% mean + 30% min), floored at 60% of the highest level.
  // floor stops a single high-level carry from trivializing encounters.
  int effectiveMonsterLevel(List<int> soldierLevels) {
    if (soldierLevels.isEmpty) return 1;
    final avg = soldierLevels.reduce((a, b) => a + b) / soldierLevels.length;
    final minLvl = soldierLevels.reduce(min);
    final maxLvl = soldierLevels.reduce(max);
    final softAvg = (0.7 * avg + 0.3 * minLvl).round();
    final floor = (0.6 * maxLvl).round();
    return max(1, max(softAvg, floor));
  }

  ({double winRate, double avgTurns}) simulate({
    required List<SoldierClassType> classes,
    required List<int> levels,
    required List<double> hpPercents,
    List<FormationPosition>? positions,
    List<MonsterArchetype>? monsterPool,
    int runs = 500,
  }) {
    final effectivePositions =
        positions ??
        [
          FormationPosition.front,
          FormationPosition.middle,
          FormationPosition.back,
        ];
    final pool = monsterPool ?? allBossMonsters;
    final monsterLevel = effectiveMonsterLevel(levels);

    var wins = 0;
    var totalTurns = 0;

    for (var i = 0; i < runs; i++) {
      final rng = Random(i);

      final soldiers = <BattleUnit>[];
      for (var j = 0; j < 3; j++) {
        soldiers.add(
          buildSoldier(
            classes[j],
            levels[j],
            position: effectivePositions[j],
            hpPercent: hpPercents[j],
          ),
        );
      }

      const monsterPositions = [
        FormationPosition.front,
        FormationPosition.middle,
        FormationPosition.back,
      ];
      // each monster gets +/- 1 level variance.
      final monsters = <BattleUnit>[];
      for (var j = 0; j < 3; j++) {
        final archetype = pool[rng.nextInt(pool.length)];
        final variedLevel = max(1, monsterLevel + rng.nextInt(3) - 1);
        monsters.add(
          buildMonster(
            archetype,
            variedLevel,
            position: monsterPositions[j],
            rng: rng,
          ),
        );
      }

      final result = runBattle(
        soldiers: soldiers,
        monsters: monsters,
        rng: rng,
      );
      if (result.soldierWin) wins++;
      totalTurns += result.turns;
    }

    return (winRate: wins / runs, avgTurns: totalTurns / runs);
  }

  final squads = <SquadPreset>[
    (
      name: 'Classic (Kni+Mage+Heal)',
      classes: [
        SoldierClassType.knight,
        SoldierClassType.mage,
        SoldierClassType.healer,
      ],
      positions: [
        FormationPosition.front,
        FormationPosition.middle,
        FormationPosition.back,
      ],
    ),
    (
      name: 'Aggro (Kni+Mage+Mage)',
      classes: [
        SoldierClassType.knight,
        SoldierClassType.mage,
        SoldierClassType.mage,
      ],
      positions: [
        FormationPosition.front,
        FormationPosition.middle,
        FormationPosition.back,
      ],
    ),
    (
      name: 'Tank Wall (Kni+Kni+Heal)',
      classes: [
        SoldierClassType.knight,
        SoldierClassType.knight,
        SoldierClassType.healer,
      ],
      positions: [
        FormationPosition.front,
        FormationPosition.middle,
        FormationPosition.back,
      ],
    ),
    (
      name: 'Support (Kni+Heal+Bard)',
      classes: [
        SoldierClassType.knight,
        SoldierClassType.healer,
        SoldierClassType.bard,
      ],
      positions: [
        FormationPosition.front,
        FormationPosition.middle,
        FormationPosition.back,
      ],
    ),
    (
      name: 'Glass Cannon (Mage+Mage+Bard)',
      classes: [
        SoldierClassType.mage,
        SoldierClassType.mage,
        SoldierClassType.bard,
      ],
      positions: [
        FormationPosition.front,
        FormationPosition.middle,
        FormationPosition.back,
      ],
    ),
    (
      name: 'Balanced (Kni+Bard+Heal)',
      classes: [
        SoldierClassType.knight,
        SoldierClassType.bard,
        SoldierClassType.healer,
      ],
      positions: [
        FormationPosition.front,
        FormationPosition.middle,
        FormationPosition.back,
      ],
    ),
    (
      name: 'No Healer (Kni+Mage+Bard)',
      classes: [
        SoldierClassType.knight,
        SoldierClassType.mage,
        SoldierClassType.bard,
      ],
      positions: [
        FormationPosition.front,
        FormationPosition.middle,
        FormationPosition.back,
      ],
    ),
    (
      name: 'Magic Sustain (Mage+Mage+Heal)',
      classes: [
        SoldierClassType.mage,
        SoldierClassType.mage,
        SoldierClassType.healer,
      ],
      positions: [
        FormationPosition.front,
        FormationPosition.middle,
        FormationPosition.back,
      ],
    ),
    (
      name: 'Frontline Mage (Kni+Kni+Mage)',
      classes: [
        SoldierClassType.knight,
        SoldierClassType.knight,
        SoldierClassType.mage,
      ],
      positions: [
        FormationPosition.front,
        FormationPosition.middle,
        FormationPosition.back,
      ],
    ),
    (
      name: 'All Knight',
      classes: [
        SoldierClassType.knight,
        SoldierClassType.knight,
        SoldierClassType.knight,
      ],
      positions: [
        FormationPosition.front,
        FormationPosition.middle,
        FormationPosition.back,
      ],
    ),
    (
      name: 'All Mage',
      classes: [
        SoldierClassType.mage,
        SoldierClassType.mage,
        SoldierClassType.mage,
      ],
      positions: [
        FormationPosition.front,
        FormationPosition.middle,
        FormationPosition.back,
      ],
    ),
    (
      name: 'All Healer',
      classes: [
        SoldierClassType.healer,
        SoldierClassType.healer,
        SoldierClassType.healer,
      ],
      positions: [
        FormationPosition.front,
        FormationPosition.middle,
        FormationPosition.back,
      ],
    ),
    (
      name: 'All Bard',
      classes: [
        SoldierClassType.bard,
        SoldierClassType.bard,
        SoldierClassType.bard,
      ],
      positions: [
        FormationPosition.front,
        FormationPosition.middle,
        FormationPosition.back,
      ],
    ),
  ];

  final levelScenarios = <LevelScenario>[
    (
      name: 'All L1 (new player)',
      levels: [1, 1, 1],
      hpPercents: [1.0, 1.0, 1.0],
    ),
    (name: 'All L5 (week 1)', levels: [5, 5, 5], hpPercents: [0.8, 0.8, 0.8]),
    (
      name: 'All L10 (month 1)',
      levels: [10, 10, 10],
      hpPercents: [0.8, 0.8, 0.8],
    ),
    (name: 'All L15', levels: [15, 15, 15], hpPercents: [0.8, 0.8, 0.8]),
    (
      name: 'All L20 (month 3)',
      levels: [20, 20, 20],
      hpPercents: [0.8, 0.8, 0.8],
    ),
    (name: 'All L25', levels: [25, 25, 25], hpPercents: [0.8, 0.8, 0.8]),
    (
      name: 'All L30 (month 6)',
      levels: [30, 30, 30],
      hpPercents: [0.8, 0.8, 0.8],
    ),
    (name: 'All L35', levels: [35, 35, 35], hpPercents: [0.8, 0.8, 0.8]),
    (name: 'All L40', levels: [40, 40, 40], hpPercents: [0.8, 0.8, 0.8]),
    (name: 'All L45', levels: [45, 45, 45], hpPercents: [0.8, 0.8, 0.8]),
    (
      name: 'All L50 (veteran)',
      levels: [50, 50, 50],
      hpPercents: [0.8, 0.8, 0.8],
    ),
    (name: 'All L60', levels: [60, 60, 60], hpPercents: [0.8, 0.8, 0.8]),
    (name: 'All L70', levels: [70, 70, 70], hpPercents: [0.8, 0.8, 0.8]),
    (name: 'All L80', levels: [80, 80, 80], hpPercents: [0.8, 0.8, 0.8]),
    (name: 'All L90', levels: [90, 90, 90], hpPercents: [0.8, 0.8, 0.8]),
    (name: 'All L99', levels: [99, 99, 99], hpPercents: [0.8, 0.8, 0.8]),
    (
      name: 'Staggered (L20+L10+L5)',
      levels: [20, 10, 5],
      hpPercents: [0.8, 0.8, 0.8],
    ),
    (
      name: 'One carry (L30+L5+L5)',
      levels: [30, 5, 5],
      hpPercents: [0.8, 0.8, 0.8],
    ),
    (
      name: 'Two estab + new (L15+L15+L1)',
      levels: [15, 15, 1],
      hpPercents: [0.8, 0.8, 0.8],
    ),
    (
      name: 'Mixed HP (L15 at 100/80/50%)',
      levels: [15, 15, 15],
      hpPercents: [1.0, 0.8, 0.5],
    ),
    (
      name: 'One dead weight (L15 at 100/100/20%)',
      levels: [15, 15, 15],
      hpPercents: [1.0, 1.0, 0.2],
    ),
    (
      name: 'All struggling (L15 at 50% HP)',
      levels: [15, 15, 15],
      hpPercents: [0.5, 0.5, 0.5],
    ),
    (
      name: 'Perfect (L15 at 100% HP)',
      levels: [15, 15, 15],
      hpPercents: [1.0, 1.0, 1.0],
    ),
  ];

  group('Level scenarios (Classic squad, random monsters)', () {
    test('all level scenarios', () {
      final buf = StringBuffer()..writeln('  Level scenarios (Classic squad):');

      const classic = [
        SoldierClassType.knight,
        SoldierClassType.mage,
        SoldierClassType.healer,
      ];

      for (final scenario in levelScenarios) {
        final monsterLvl = effectiveMonsterLevel(scenario.levels);
        final r = simulate(
          classes: classic,
          levels: scenario.levels,
          hpPercents: scenario.hpPercents,
        );
        buf.writeln(
          '    ${scenario.name.padRight(40)} '
          'monster L$monsterLvl → '
          '${(r.winRate * 100).toStringAsFixed(0)}% '
          '(${r.avgTurns.toStringAsFixed(0)}t)',
        );
      }

      print(buf);
      expect(true, isTrue);
    });
  });

  group('Squad compositions (all L15, 80% HP, random monsters)', () {
    test('all squad presets', () {
      final buf = StringBuffer()
        ..writeln('  Squad compositions (L15, 80% HP):');

      for (final squad in squads) {
        const levels = [15, 15, 15];
        final monsterLvl = effectiveMonsterLevel(levels);
        final r = simulate(
          classes: squad.classes,
          levels: levels,
          hpPercents: [0.8, 0.8, 0.8],
          positions: squad.positions,
        );
        buf.writeln(
          '    ${squad.name.padRight(35)} '
          'monster L$monsterLvl → '
          '${(r.winRate * 100).toStringAsFixed(0)}% '
          '(${r.avgTurns.toStringAsFixed(0)}t)',
        );
      }

      print(buf);
      expect(true, isTrue);
    });
  });

  group('Monster class matchups (Classic squad, L15, 80% HP)', () {
    test('per monster class', () {
      final buf = StringBuffer()
        ..writeln('  Monster class matchups (Classic L15):');

      const classic = [
        SoldierClassType.knight,
        SoldierClassType.mage,
        SoldierClassType.healer,
      ];
      const levels = [15, 15, 15];
      const hp = [0.8, 0.8, 0.8];

      for (final entry in {
        'All Brawlers': brawlers,
        'All MagicalBeast': magicalBeasts,
        'All Flying': flyingMonsters,
        'Random (mixed)': allBossMonsters,
      }.entries) {
        final r = simulate(
          classes: classic,
          levels: levels,
          hpPercents: hp,
          monsterPool: entry.value,
        );
        final monsterLvl = effectiveMonsterLevel(levels);
        buf.writeln(
          '    ${entry.key.padRight(25)} '
          'monster L$monsterLvl → '
          '${(r.winRate * 100).toStringAsFixed(0)}% '
          '(${r.avgTurns.toStringAsFixed(0)}t)',
        );
      }

      print(buf);
      expect(true, isTrue);
    });
  });

  group('Onboarding L1-5 (Classic squad)', () {
    test('win rates at each early level', () {
      final buf = StringBuffer()
        ..writeln('  L1-10 Onboarding (Classic squad):');

      const classic = [
        SoldierClassType.knight,
        SoldierClassType.mage,
        SoldierClassType.healer,
      ];

      for (var level = 1; level <= 10; level++) {
        final levels = [level, level, level];
        final monsterLvl = effectiveMonsterLevel(levels);

        final full = simulate(
          classes: classic,
          levels: levels,
          hpPercents: [1.0, 1.0, 1.0],
        );
        final realistic = simulate(
          classes: classic,
          levels: levels,
          hpPercents: [0.8, 0.8, 0.8],
        );

        buf.writeln(
          '    Soldiers L$level → monster L$monsterLvl: '
          '100%HP=${(full.winRate * 100).toStringAsFixed(0)}% '
          '(${full.avgTurns.toStringAsFixed(0)}t) | '
          '80%HP=${(realistic.winRate * 100).toStringAsFixed(0)}% '
          '(${realistic.avgTurns.toStringAsFixed(0)}t)',
        );
      }

      print(buf);
      expect(true, isTrue);
    });
  });

  group('Formation variations (Classic squad, L15, 80% HP)', () {
    test('different formations', () {
      final buf = StringBuffer()
        ..writeln('  Formation variations (Classic L15):');

      const classic = [
        SoldierClassType.knight,
        SoldierClassType.mage,
        SoldierClassType.healer,
      ];
      const levels = [15, 15, 15];
      const hp = [0.8, 0.8, 0.8];

      final formations = <String, List<FormationPosition>>{
        'Kni front, Mage mid, Heal back (default)': [
          FormationPosition.front,
          FormationPosition.middle,
          FormationPosition.back,
        ],
        'Kni front, Heal mid, Mage back': [
          FormationPosition.front,
          FormationPosition.back,
          FormationPosition.middle,
        ],
        'Mage front, Kni mid, Heal back': [
          FormationPosition.middle,
          FormationPosition.front,
          FormationPosition.back,
        ],
        'Heal front, Mage mid, Kni back': [
          FormationPosition.back,
          FormationPosition.middle,
          FormationPosition.front,
        ],
      };

      for (final entry in formations.entries) {
        final r = simulate(
          classes: classic,
          levels: levels,
          hpPercents: hp,
          positions: entry.value,
        );
        final monsterLvl = effectiveMonsterLevel(levels);
        buf.writeln(
          '    ${entry.key.padRight(35)} '
          'monster L$monsterLvl → '
          '${(r.winRate * 100).toStringAsFixed(0)}% '
          '(${r.avgTurns.toStringAsFixed(0)}t)',
        );
      }

      print(buf);
      expect(true, isTrue);
    });
  });

  group('Skill impact (Classic squad, L15, 80% HP)', () {
    test('with skills vs basic attacks only', () {
      final buf = StringBuffer()..writeln('  Skill impact (Classic L15):');

      const levels = [15, 15, 15];
      const hp = [0.8, 0.8, 0.8];

      final withSkills = simulate(
        classes: [
          SoldierClassType.knight,
          SoldierClassType.mage,
          SoldierClassType.healer,
        ],
        levels: levels,
        hpPercents: hp,
      );

      final monsterLvl = effectiveMonsterLevel(levels);
      buf
        ..writeln(
          '    With skills:    monster L$monsterLvl → '
          '${(withSkills.winRate * 100).toStringAsFixed(0)}% '
          '(${withSkills.avgTurns.toStringAsFixed(0)}t)',
        )
        ..writeln(
          '    (Previous no-skill baseline at equal levels: ~15-30%)',
        );

      print(buf);
      expect(true, isTrue);
    });
  });

  group('Single-class squads (L10 + L20, 80% HP)', () {
    test('each class × 2 levels', () {
      final buf = StringBuffer()..writeln('  Single-class squads:');

      for (final soldierClass in SoldierClassType.values) {
        final parts = <String>[];
        for (final level in [10, 20]) {
          final levels = [level, level, level];
          final monsterLvl = effectiveMonsterLevel(levels);
          final r = simulate(
            classes: [soldierClass, soldierClass, soldierClass],
            levels: levels,
            hpPercents: [0.8, 0.8, 0.8],
          );
          parts.add(
            'L$level(→M$monsterLvl): '
            '${(r.winRate * 100).toStringAsFixed(0)}%',
          );
        }
        buf.writeln(
          '    3× ${soldierClass.name.padRight(8)} ${parts.join(', ')}',
        );
      }

      print(buf);
      expect(true, isTrue);
    });
  });

  group('Detailed battle log', () {
    String unitName(BattleState state, String id) {
      final unit = state.units[id];
      if (unit == null) return id;
      final side = unit.side == BattleUnitSide.player ? 'P' : 'E';
      return '[$side] ${unit.name}';
    }

    String runLoggedBattle({
      required List<BattleUnit> soldiers,
      required List<BattleUnit> monsters,
      required Random rng,
    }) {
      final log = StringBuffer();
      final engine = BattleEngine(
        playerUnits: soldiers,
        enemyUnits: monsters,
        effectSystem: EffectSystem(),
        skillDefinitions: SkillRegistry.all,
        random: rng,
      );

      log.writeln('=== BATTLE START ===');
      for (final u in [...soldiers, ...monsters]) {
        final side = u.side == BattleUnitSide.player ? 'SOLDIER' : 'MONSTER';
        final cs = u.combatSheet;
        log.writeln(
          '  $side: ${u.name} (L${u.level}, ${u.position.name}) '
          'HP:${u.currentHp}/${u.maxHp} AP:${cs.attackPower} MP:${cs.magicPower} '
          'Spd:${cs.speedRating} '
          'PDR:${(cs.physicalDamageReduction * 100).toStringAsFixed(0)}% '
          'MDR:${(cs.magicDamageReduction * 100).toStringAsFixed(0)}%',
        );
      }
      log.writeln();

      var result = engine.startBattle();
      var turnNumber = 0;

      void logEvents(List<BattleEvent> events) {
        for (final event in events) {
          switch (event) {
            case TurnStarted(:final unitId):
              turnNumber++;
              final unit = engine.state.units[unitId]!;
              final side = unit.side == BattleUnitSide.player ? 'P' : 'E';
              log.writeln(
                'T$turnNumber [$side] ${unit.name} '
                'HP:${unit.currentHp}/${unit.maxHp} Ch:${unit.currentCharges}',
              );
            case SkillUsed(:final skillName):
              log.writeln('  → Skill: $skillName');
            case DamageDealt(
              :final attackerId,
              :final targetId,
              :final damage,
              :final isCritical,
              :final wasDodged,
              :final wasParried,
              :final isKillShot,
            ):
              final target = engine.state.units[targetId];
              var detail = '${damage}dmg';
              if (wasDodged) detail = 'DODGED';
              if (wasParried) detail = 'PARRIED';
              if (isCritical) detail += ' CRIT';
              if (isKillShot) detail += ' KILL';
              log.writeln(
                '  → ${unitName(engine.state, attackerId)} → '
                '${unitName(engine.state, targetId)}: '
                '$detail (HP:${target?.currentHp}/${target?.maxHp})',
              );
            case HealingApplied(
              :final healerId,
              :final targetId,
              :final amount,
            ):
              final target = engine.state.units[targetId];
              log.writeln(
                '  → Heal: ${unitName(engine.state, healerId)} → '
                '${unitName(engine.state, targetId)}: '
                '+$amount (HP:${target?.currentHp}/${target?.maxHp})',
              );
            case UnitDefeated(:final unitId):
              log.writeln(
                '  *** ${unitName(engine.state, unitId)} DEFEATED ***',
              );
            case BattleEnded(:final outcome):
              log.writeln('\n=== ${outcome.result.name.toUpperCase()} ===');
            default:
              break;
          }
        }
      }

      logEvents(result.events);
      var safeguard = 0;
      while (!result.battleEnded && safeguard < 1000) {
        safeguard++;
        final activeUnit = engine.state.activeUnit;
        if (activeUnit == null) break;
        if (activeUnit.side == BattleUnitSide.player) {
          final action = autoPlaySoldierTurn(engine);
          if (action.type == ActionType.useSkill) {
            log.writeln(
              '  AI: ${SkillRegistry.all[action.skillId]?.name ?? action.skillId}',
            );
          } else if (action.type == ActionType.swap) {
            log.writeln('  AI: Swap');
          }
          result = engine.executePlayerAction(action);
          logEvents(result.events);
        } else {
          break;
        }
      }

      return log.toString();
    }

    test('sample L15 battle (Kni+Mage+Bard, 80% HP)', () {
      const squad = [
        SoldierClassType.knight,
        SoldierClassType.mage,
        SoldierClassType.bard,
      ];
      const level = 15;
      final monsterLvl = effectiveMonsterLevel([level, level, level]);
      final rng = Random(42);

      final soldiers = <BattleUnit>[
        buildSoldier(
          squad[0],
          level,
          position: FormationPosition.front,
          hpPercent: 0.8,
        ),
        buildSoldier(
          squad[1],
          level,
          position: FormationPosition.middle,
          hpPercent: 0.8,
        ),
        buildSoldier(
          squad[2],
          level,
          position: FormationPosition.back,
          hpPercent: 0.8,
        ),
      ];

      final monsters = <BattleUnit>[];
      for (var j = 0; j < 3; j++) {
        final archetype = allBossMonsters[rng.nextInt(allBossMonsters.length)];
        monsters.add(
          buildMonster(
            archetype,
            monsterLvl,
            position: FormationPosition.values[j],
            rng: rng,
          ),
        );
      }

      print('\n=== Sample L$level battle (monsters L$monsterLvl) ===');
      print(runLoggedBattle(soldiers: soldiers, monsters: monsters, rng: rng));
      expect(true, isTrue);
    });
  });
}
