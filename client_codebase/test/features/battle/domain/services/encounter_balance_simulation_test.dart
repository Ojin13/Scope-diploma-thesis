@Tags(['simulation'])
library;

// Simulation tests intentionally write balance reports to stdout for analysis.
// ignore_for_file: avoid_print

import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/engine/auto_battle_simulator.dart';
import 'package:scope/features/battle/domain/engine/damage_calculator.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/avatar_class_base_stats.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/class_combat_profile.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';
import 'package:scope/features/battle/domain/services/encounter_budget_service.dart';
import 'package:scope/features/battle/domain/services/real_life_stat_zone_service.dart';
import 'package:scope/features/monsters/domain/data/monster_archetype_registry.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/item_catalog/item_budget_calculator.dart';
import 'package:scope_core/layers/domain/item_catalog/item_template.dart';
import 'package:scope_core/layers/domain/item_catalog/item_template_registry.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes_container.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/layers/domain/services/avatar_stats_service.dart';
import 'package:scope_core/layers/domain/services/identity_attributes_allocation_service.dart';

const _gearProfiles = <String, Map<ItemType, ItemRarity>>{
  'baseline': {
    ItemType.weapon: ItemRarity.common,
    ItemType.armor: ItemRarity.common,
    ItemType.helmet: ItemRarity.common,
    ItemType.gloves: ItemRarity.common,
    ItemType.shoes: ItemRarity.common,
    ItemType.belt: ItemRarity.common,
    ItemType.ring: ItemRarity.common,
    ItemType.necklace: ItemRarity.common,
  },
  'early': {
    ItemType.weapon: ItemRarity.rare,
    ItemType.armor: ItemRarity.rare,
    ItemType.helmet: ItemRarity.rare,
    ItemType.gloves: ItemRarity.common,
    ItemType.shoes: ItemRarity.common,
    ItemType.belt: ItemRarity.common,
    ItemType.ring: ItemRarity.common,
    ItemType.necklace: ItemRarity.common,
  },
  'mid': {
    ItemType.weapon: ItemRarity.epic,
    ItemType.armor: ItemRarity.epic,
    ItemType.helmet: ItemRarity.rare,
    ItemType.gloves: ItemRarity.rare,
    ItemType.shoes: ItemRarity.rare,
    ItemType.belt: ItemRarity.rare,
    ItemType.ring: ItemRarity.common,
    ItemType.necklace: ItemRarity.common,
  },
  'late': {
    ItemType.weapon: ItemRarity.legendary,
    ItemType.armor: ItemRarity.legendary,
    ItemType.helmet: ItemRarity.epic,
    ItemType.gloves: ItemRarity.epic,
    ItemType.shoes: ItemRarity.epic,
    ItemType.belt: ItemRarity.rare,
    ItemType.ring: ItemRarity.rare,
    ItemType.necklace: ItemRarity.rare,
  },
};

// players fill weapon/armor first, accessories last.
const _slotsFilledByLevel = <int, Set<ItemType>>{
  1: {},
  2: {ItemType.weapon, ItemType.armor},
  3: {ItemType.weapon, ItemType.armor, ItemType.helmet, ItemType.gloves},
  4: {
    ItemType.weapon,
    ItemType.armor,
    ItemType.helmet,
    ItemType.gloves,
    ItemType.shoes,
    ItemType.belt,
  },
  5: {
    ItemType.weapon,
    ItemType.armor,
    ItemType.helmet,
    ItemType.gloves,
    ItemType.shoes,
    ItemType.belt,
    ItemType.ring,
  },
};

// L6+ has all 8 slots filled.
Set<ItemType> _filledSlotsAt(int level) {
  if (level >= 6) return ItemBudgetCalculator.slotShares.keys.toSet();
  return _slotsFilledByLevel[level] ?? {};
}

// focused = ceiling, typical = realistic, random = stress floor.
enum BuildProfile { focused, typical, random }

// order: armor, strength/intelligence (primary), off-stat, speed, luck, vit.
const _skillWeights = <BuildProfile, List<double>>{
  BuildProfile.typical: [0.04, 0.55, 0.02, 0.04, 0.05, 0.30],
  BuildProfile.random: [0.08, 0.40, 0.04, 0.06, 0.07, 0.35],
};

// individual stats are capped at 99.
BattleCombatStats _randomSkillAllocation(
  int totalPoints,
  AvatarClass avatarClass,
  IdentityAttributesContainer initial,
  Random random, {
  BuildProfile profile = BuildProfile.random,
}) {
  final isWizard = avatarClass == AvatarClass.wizard;
  final raw = _skillWeights[profile]!;
  final weights = <double>[
    raw[0],
    if (isWizard) raw[2] else raw[1],
    if (isWizard) raw[1] else raw[2],
    raw[3],
    raw[4],
    raw[5],
  ];

  final allocated = [0, 0, 0, 0, 0, 0];
  final currentStats = [
    initial.armor,
    initial.strength,
    initial.intelligence,
    initial.speed,
    initial.luck,
    initial.vitality,
  ];

  // capped stats get zero weight so leftover points go elsewhere.
  for (var p = 0; p < totalPoints; p++) {
    var totalWeight = 0.0;
    for (var i = 0; i < 6; i++) {
      if (currentStats[i] + allocated[i] >= 99) {
        continue;
      }
      totalWeight += weights[i];
    }
    if (totalWeight <= 0) break;

    var roll = random.nextDouble() * totalWeight;
    for (var i = 0; i < 6; i++) {
      if (currentStats[i] + allocated[i] >= 99) continue;
      roll -= weights[i];
      if (roll <= 0) {
        allocated[i]++;
        break;
      }
    }
  }

  return BattleCombatStats(
    armor: initial.armor + allocated[0],
    strength: initial.strength + allocated[1],
    intelligence: initial.intelligence + allocated[2],
    speed: initial.speed + allocated[3],
    luck: initial.luck + allocated[4],
    vitality: initial.vitality + allocated[5],
  );
}

const _allStatKeys = [
  'attackPower',
  'magicPower',
  'armorPoints',
  'magicDefensePoints',
  'maxHp',
  'speedPoints',
  'luckPoints',
];

ItemTemplate _pickTemplate(
  AvatarClass avatarClass,
  ItemType slot,
  BuildProfile profile,
  Random? random,
) {
  final classTemplates = ItemTemplateRegistry.byClass(
    avatarClass,
  ).where((t) => t.itemType == slot).toList();
  final sharedTemplates = ItemTemplateRegistry.byClass(
    null,
  ).where((t) => t.itemType == slot).toList();

  if (profile == BuildProfile.focused || random == null) {
    return classTemplates.isNotEmpty
        ? classTemplates.first
        : sharedTemplates.first;
  }

  if (profile == BuildProfile.typical && classTemplates.isNotEmpty) {
    if (random.nextDouble() < 0.70) {
      return classTemplates[random.nextInt(classTemplates.length)];
    }
  }

  final all = [...classTemplates, ...sharedTemplates];
  return all[random.nextInt(all.length)];
}

Map<String, int> _computeEquipmentStats(
  AvatarClass avatarClass,
  int level, {
  Map<ItemType, ItemRarity>? slotRarities,
  bool realisticGear = false,
  Random? random,
  BuildProfile profile = BuildProfile.focused,
}) {
  final rarities = slotRarities ?? _gearProfiles['baseline']!;
  final filledSlots = realisticGear ? _filledSlotsAt(level) : null;
  final totals = <String, int>{};
  for (final slot in ItemType.values) {
    if (!ItemBudgetCalculator.slotShares.containsKey(slot)) continue;
    if (filledSlots != null && !filledSlots.contains(slot)) continue;

    final rarity = rarities[slot] ?? ItemRarity.common;
    final template = _pickTemplate(avatarClass, slot, profile, random);

    if (random != null && profile != BuildProfile.focused) {
      final levelBonus = rarity == ItemRarity.common ? 0 : random.nextInt(4);
      final itemLevel = level + levelBonus;

      final variance =
          (random.nextDouble() * 2 - 1) * ItemBudgetCalculator.maxVariance;

      final maxBonus = ItemBudgetCalculator.maxBonusStatCount[rarity]!;
      final bonusCount = random.nextInt(maxBonus + 1);

      final baseBudgetFraction = bonusCount == 0
          ? 1.0
          : 1.0 - ItemBudgetCalculator.bonusBudgetFraction;

      final baseStats = ItemBudgetCalculator.computeBaseStats(
        template: template,
        level: itemLevel,
        rarity: rarity,
        varianceFactor: variance,
        baseBudgetFraction: baseBudgetFraction,
      );
      for (final entry in baseStats.entries) {
        totals[entry.key] = (totals[entry.key] ?? 0) + entry.value;
      }

      if (bonusCount > 0) {
        final templateKeys = template.statWeights.keys.toSet();
        final pool = _allStatKeys
            .where((k) => !templateKeys.contains(k))
            .toList();
        final bonusKeys = (pool..shuffle(random))
            .take(min(bonusCount, pool.length))
            .toList();

        if (bonusKeys.isNotEmpty) {
          final bonusStats = ItemBudgetCalculator.computeBonusStats(
            template: template,
            level: itemLevel,
            rarity: rarity,
            bonusStatKeys: bonusKeys,
            varianceFactor: variance,
          );
          for (final entry in bonusStats.entries) {
            totals[entry.key] = (totals[entry.key] ?? 0) + entry.value;
          }
        }
      }
    } else {
      final stats = ItemBudgetCalculator.computeBaseStats(
        template: template,
        level: level,
        rarity: rarity,
        varianceFactor: 0,
        baseBudgetFraction: 1,
      );
      for (final entry in stats.entries) {
        totals[entry.key] = (totals[entry.key] ?? 0) + entry.value;
      }
    }
  }
  return totals;
}

// only register simulations under --dart-define=RUN_SIMULATIONS=true.
// very_good test --optimization bypasses library-level @Skip and tags.
const _runSimulations = bool.fromEnvironment('RUN_SIMULATIONS');

void main() {
  if (!_runSimulations) {
    return;
  }
  late CombatSheetService combatSheetService;
  late EncounterBudgetService encounterBudgetService;
  late AutoBattleSimulator simulator;

  setUp(() {
    combatSheetService = CombatSheetService();
    encounterBudgetService = EncounterBudgetService(combatSheetService);
    final effectSystem = EffectSystem();
    simulator = AutoBattleSimulator(
      damageCalculator: DamageCalculator(effectSystem: effectSystem),
      effectSystem: effectSystem,
    );
  });

  BattleUnit buildAvatar(
    int level,
    AvatarClass avatarClass, {
    Map<ItemType, ItemRarity>? slotRarities,
    bool naked = false,
    bool realisticGear = false,
    Random? random,
    BuildProfile profile = BuildProfile.focused,
    RealLifeStats? realLifeStats,
  }) {
    final classBase = AvatarClassBaseStats.forClass(avatarClass);
    final equip = naked
        ? <String, int>{}
        : _computeEquipmentStats(
            avatarClass,
            level,
            slotRarities: slotRarities,
            realisticGear: realisticGear,
            random: random,
            profile: profile,
          );

    final baseline = UnitBaseline(
      attackPower: classBase.attackPower + (equip['attackPower'] ?? 0),
      magicPower: classBase.magicPower + (equip['magicPower'] ?? 0),
      armorPoints: classBase.armorPoints + (equip['armorPoints'] ?? 0),
      magicDefensePoints:
          classBase.magicDefensePoints + (equip['magicDefensePoints'] ?? 0),
      maxHp: classBase.maxHp + (equip['maxHp'] ?? 0),
      speedPoints: classBase.speedPoints + (equip['speedPoints'] ?? 0),
      luckPoints: classBase.luckPoints + (equip['luckPoints'] ?? 0),
      baseDodgeChance: classBase.baseDodgeChance,
      basePhysicalDr: classBase.basePhysicalDr,
      baseMagicDr: classBase.baseMagicDr,
      armorPenetration: classBase.armorPenetration,
      critDamageMultiplier: classBase.critDamageMultiplier,
      magicDamageMultiplier: classBase.magicDamageMultiplier,
      baseParryChance: classBase.baseParryChance,
      strengthToMagicRatio: classBase.strengthToMagicRatio,
    );

    final isWizard = avatarClass == AvatarClass.wizard;
    final totalSkillPoints =
        IdentityAttributesAllocationService.calculateTotalSkillPoints(
          level: level,
          pointsPerLevel: AvatarStatsService.skillPointsPerLevel,
        );
    final initial = AvatarStatsService.getInitialStats(avatarClass);

    // focused: 50/50 primary/VIT. typical/random: weighted distribution.
    final BattleCombatStats identityAttributes;
    if (random != null && profile != BuildProfile.focused) {
      identityAttributes = _randomSkillAllocation(
        totalSkillPoints,
        avatarClass,
        initial,
        random,
        profile: profile,
      );
    } else {
      final primaryAlloc = totalSkillPoints ~/ 2;
      final vitAlloc = totalSkillPoints - primaryAlloc;
      identityAttributes = BattleCombatStats(
        armor: initial.armor,
        strength: initial.strength + (isWizard ? 0 : primaryAlloc),
        intelligence: initial.intelligence + (isWizard ? primaryAlloc : 0),
        speed: initial.speed,
        luck: initial.luck,
        vitality: initial.vitality + vitAlloc,
      );
    }

    var combatSheet = combatSheetService.derive(
      baseline: baseline,
      identityAttributes: identityAttributes,
    );

    if (realLifeStats != null) {
      combatSheet = RealLifeStatZoneService.applyZoneModifiers(
        combatSheet: combatSheet,
        realLifeStats: realLifeStats,
      );
    }

    return BattleUnit(
      id: 'avatar',
      name: 'Reference Avatar',
      imagePath: '',
      side: BattleUnitSide.player,
      sourceType: BattleUnitType.avatar,
      baseStats: identityAttributes,
      combatSheet: combatSheet,
      currentHp: combatSheet.maxHp,
      maxHp: combatSheet.maxHp,
      position: FormationPosition.front,
      classAttackConfig: ClassAttackConfig.avatarAttacks[avatarClass]!,
      avatarClass: avatarClass,
    );
  }

  BattleUnit buildMonster(int level, MonsterArchetype archetype) {
    final combatSheet = encounterBudgetService.deriveBossMonsterSheet(
      level: level,
      archetypeWeights: archetype.weights,
      monsterClass: archetype.monsterClass,
    );

    return BattleUnit(
      id: 'boss',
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
      position: FormationPosition.front,
      classAttackConfig:
          ClassAttackConfig.monsterAttacks[archetype.monsterClass]!,
    );
  }

  double simulateWinRate({
    required int level,
    required AvatarClass avatarClass,
    required MonsterArchetype archetype,
    Map<ItemType, ItemRarity>? slotRarities,
    bool naked = false,
    bool realisticGear = false,
    BuildProfile profile = BuildProfile.focused,
    RealLifeStats? realLifeStats,
    int runs = 500,
  }) {
    final useRandom = profile != BuildProfile.focused;
    var wins = 0;
    for (var i = 0; i < runs; i++) {
      final avatar = buildAvatar(
        level,
        avatarClass,
        slotRarities: slotRarities,
        naked: naked,
        realisticGear: realisticGear,
        random: useRandom ? Random(i) : null,
        profile: profile,
        realLifeStats: realLifeStats,
      );
      final monster = buildMonster(level, archetype);
      final result = simulator.run(unitA: avatar, unitB: monster);
      if (result.unitB.currentHp <= 0) wins++;
    }
    return wins / runs;
  }

  final levels = [1, for (var l = 5; l <= 95; l += 5) l, 99];
  const allMonsters = MonsterArchetypeRegistry.all;

  // shamans are excluded from 1v1 boss fights because their support
  // profile makes them trivial.
  final bossMonsters = allMonsters
      .where((m) => m.monsterClass != MonsterClassType.shaman)
      .toList();

  group(
    'Boss fight balance - all classes × ${bossMonsters.length} monsters (no shaman) × ${levels.length} levels',
    () {
      for (final avatarClass in AvatarClass.values) {
        test(
          '${avatarClass.name}: avg win rate across ${bossMonsters.length} monsters',
          () {
            final perLevelRates = <int, double>{};
            final perLevelPerClass =
                <int, Map<MonsterClassType, List<double>>>{};

            for (final level in levels) {
              var totalWins = 0;
              var totalRuns = 0;
              final classRates = <MonsterClassType, List<double>>{};

              for (final archetype in bossMonsters) {
                final winRate = simulateWinRate(
                  level: level,
                  avatarClass: avatarClass,
                  archetype: archetype,
                  realisticGear: true,
                  profile: BuildProfile.typical,
                );
                totalWins += (winRate * 500).round();
                totalRuns += 500;

                classRates
                    .putIfAbsent(archetype.monsterClass, () => [])
                    .add(winRate);
              }

              perLevelRates[level] = totalWins / totalRuns;
              perLevelPerClass[level] = classRates;
            }

            final buf = StringBuffer()
              ..writeln(
                '  ${avatarClass.name.toUpperCase()} win rates '
                '(${bossMonsters.length} monsters, no shaman, 500 runs each):',
              );

            for (final level in levels) {
              final avg = perLevelRates[level]!;
              buf.write('    L$level: ${(avg * 100).toStringAsFixed(1)}%');

              final classRates = perLevelPerClass[level]!;
              final parts = <String>[];
              for (final mc in MonsterClassType.values) {
                final rates = classRates[mc];
                if (rates == null || rates.isEmpty) continue;
                final classAvg = rates.reduce((a, b) => a + b) / rates.length;
                parts.add(
                  '${mc.name}: ${(classAvg * 100).toStringAsFixed(0)}%',
                );
              }
              buf.writeln('  [${parts.join(', ')}]');
            }

            final overall =
                perLevelRates.values.reduce((a, b) => a + b) /
                perLevelRates.length;
            buf.writeln('    OVERALL: ${(overall * 100).toStringAsFixed(1)}%');

            print(buf);

            for (final level in levels) {
              final rate = perLevelRates[level]!;
              if (level <= 5) {
                expect(
                  rate,
                  greaterThan(0.55),
                  reason:
                      '${avatarClass.name} at L$level: '
                      '${(rate * 100).toStringAsFixed(1)}% (onboarding should be >55%)',
                );
              } else {
                expect(
                  rate,
                  inInclusiveRange(0.20, 0.96),
                  reason:
                      '${avatarClass.name} at L$level: '
                      '${(rate * 100).toStringAsFixed(1)}%',
                );
              }
            }
          },
        );
      }
    },
  );

  group('Soldier phase balance', () {
    const soldierLevels = [1, 10, 25, 50];

    for (final level in soldierLevels) {
      test('level $level: avg monster power is 40-130% of soldier', () {
        final soldierBase = ClassCombatProfile
            .soldierProfiles[SoldierClassType.knight]!
            .toBaseline();
        final totalSkillPoints =
            IdentityAttributesAllocationService.calculateTotalSkillPoints(
              level: level,
              pointsPerLevel: 3,
            );
        final strAlloc = totalSkillPoints ~/ 2;
        final vitAlloc = totalSkillPoints - strAlloc;
        final soldierSheet = combatSheetService.derive(
          baseline: soldierBase,
          identityAttributes: BattleCombatStats(
            armor: 4,
            strength: 3 + strAlloc,
            intelligence: 1,
            speed: 4,
            luck: 1,
            vitality: 4 + vitAlloc,
          ),
        );

        var totalMonsterPower = 0;
        for (final archetype in allMonsters) {
          final sheet = encounterBudgetService.deriveSoldierMonsterSheet(
            level: level,
            archetypeWeights: archetype.weights,
            monsterClass: archetype.monsterClass,
          );
          totalMonsterPower += sheet.attackPower + sheet.maxHp;
        }
        final avgMonsterPower = totalMonsterPower / allMonsters.length;
        final soldierPower = soldierSheet.attackPower + soldierSheet.maxHp;
        final ratio = avgMonsterPower / soldierPower;

        print(
          '  L$level soldier: $soldierPower | '
          'avg monster: ${avgMonsterPower.round()} | '
          'ratio: ${ratio.toStringAsFixed(2)}',
        );

        expect(
          ratio,
          inInclusiveRange(0.40, 1.30),
          reason: 'Level $level ratio was ${ratio.toStringAsFixed(2)}.',
        );
      });
    }
  });

  group('Naked avatar (no equipment) - early level reality', () {
    const earlyLevels = [1, 2, 3, 4, 5];

    for (final avatarClass in AvatarClass.values) {
      test('${avatarClass.name}: naked vs baseline at L1-5', () {
        final buf = StringBuffer()
          ..writeln('  ${avatarClass.name.toUpperCase()} naked vs baseline:');

        for (final level in earlyLevels) {
          var nakedWins = 0;
          var baselineWins = 0;
          var totalRuns = 0;

          for (final archetype in bossMonsters) {
            final nakedRate = simulateWinRate(
              level: level,
              avatarClass: avatarClass,
              archetype: archetype,
              naked: true,
            );
            final baselineRate = simulateWinRate(
              level: level,
              avatarClass: avatarClass,
              archetype: archetype,
            );
            nakedWins += (nakedRate * 500).round();
            baselineWins += (baselineRate * 500).round();
            totalRuns += 500;
          }

          final nakedAvg = nakedWins / totalRuns;
          final baselineAvg = baselineWins / totalRuns;
          buf.writeln(
            '    L$level: naked=${(nakedAvg * 100).toStringAsFixed(0)}%, '
            'baseline=${(baselineAvg * 100).toStringAsFixed(0)}%',
          );
        }

        print(buf);
        expect(true, isTrue);
      });
    }
  });

  group('Gear tier impact - typical build (no shaman)', () {
    for (final avatarClass in AvatarClass.values) {
      test('${avatarClass.name}: win rate by gear tier', () {
        final buf = StringBuffer()
          ..writeln(
            '  ${avatarClass.name.toUpperCase()} by gear tier '
            '(typical build):',
          );

        for (final profileEntry in _gearProfiles.entries) {
          final profileName = profileEntry.key;
          final slotRarities = profileEntry.value;
          final perLevel = <String>[];

          for (final level in levels) {
            var totalWins = 0;
            var totalRuns = 0;

            for (final archetype in bossMonsters) {
              final winRate = simulateWinRate(
                level: level,
                avatarClass: avatarClass,
                archetype: archetype,
                slotRarities: slotRarities,
                profile: BuildProfile.typical,
              );
              totalWins += (winRate * 500).round();
              totalRuns += 500;
            }

            final avg = totalWins / totalRuns;
            perLevel.add('L$level: ${(avg * 100).toStringAsFixed(0)}%');
          }

          buf.writeln(
            '    ${profileName.padRight(10)}: ${perLevel.join(', ')}',
          );
        }

        print(buf);
        expect(true, isTrue);
      });
    }
  });

  group('Build profile comparison (no shaman)', () {
    for (final avatarClass in AvatarClass.values) {
      test('${avatarClass.name}: focused vs typical vs random', () {
        final buf = StringBuffer()
          ..writeln(
            '  ${avatarClass.name.toUpperCase()} '
            'focused / typical / random (realistic gear):',
          );

        for (final level in levels) {
          final rates = <BuildProfile, double>{};
          for (final profile in BuildProfile.values) {
            var totalWins = 0;
            var totalRuns = 0;
            for (final archetype in bossMonsters) {
              final winRate = simulateWinRate(
                level: level,
                avatarClass: avatarClass,
                archetype: archetype,
                realisticGear: true,
                profile: profile,
              );
              totalWins += (winRate * 500).round();
              totalRuns += 500;
            }
            rates[profile] = totalWins / totalRuns;
          }

          final f = (rates[BuildProfile.focused]! * 100).toStringAsFixed(0);
          final t = (rates[BuildProfile.typical]! * 100).toStringAsFixed(0);
          final r = (rates[BuildProfile.random]! * 100).toStringAsFixed(0);
          buf.writeln('    L$level: focused=$f%, typical=$t%, random=$r%');
        }

        print(buf);
        expect(true, isTrue);
      });
    }
  });

  group('Real-life zone modifier impact (random templates, no shaman)', () {
    const zoneProfiles = <String, int>{
      'danger(0)': 10,
      'neglected(30)': 30,
      'baseline(50)': 50,
      'doingWell(70)': 70,
      'mastery(90)': 90,
    };

    for (final avatarClass in AvatarClass.values) {
      test('${avatarClass.name}: win rate by real-life zone', () {
        final buf = StringBuffer()
          ..writeln(
            '  ${avatarClass.name.toUpperCase()} by real-life zone '
            '(random templates, realistic gear):',
          );

        for (final zoneEntry in zoneProfiles.entries) {
          final zoneName = zoneEntry.key;
          final statValue = zoneEntry.value;
          final rlStats = RealLifeStats(
            strength: statValue,
            intelligence: statValue,
            social: statValue,
            vitality: statValue,
            clarity: statValue,
            charisma: statValue,
            willpower: statValue,
          );

          final perLevel = <String>[];
          for (final level in levels) {
            var totalWins = 0;
            var totalRuns = 0;

            for (final archetype in bossMonsters) {
              final winRate = simulateWinRate(
                level: level,
                avatarClass: avatarClass,
                archetype: archetype,
                realisticGear: true,
                profile: BuildProfile.typical,
                realLifeStats: rlStats,
              );
              totalWins += (winRate * 500).round();
              totalRuns += 500;
            }

            final avg = totalWins / totalRuns;
            perLevel.add('L$level: ${(avg * 100).toStringAsFixed(0)}%');
          }

          buf.writeln('    ${zoneName.padRight(18)}: ${perLevel.join(', ')}');
        }

        print(buf);
        expect(true, isTrue);
      });
    }
  });

  group('Player journey - natural progression arc (no shaman)', () {
    final journeyPhases =
        <
          ({
            String name,
            List<int> phaseLevels,
            Map<ItemType, ItemRarity> gear,
            RealLifeStats zone,
          })
        >[
          (
            name: 'Day 1 (baseline gear, baseline zone)',
            phaseLevels: [1, 5],
            gear: _gearProfiles['baseline']!,
            zone: RealLifeStats(
              strength: 50,
              intelligence: 50,
              social: 50,
              vitality: 50,
              clarity: 50,
              charisma: 50,
              willpower: 50,
            ),
          ),
          (
            name: 'Week 2-4 (early gear, neglected zone)',
            phaseLevels: [10, 15],
            gear: _gearProfiles['early']!,
            zone: RealLifeStats(
              strength: 30,
              intelligence: 30,
              social: 30,
              vitality: 30,
              clarity: 30,
              charisma: 30,
              willpower: 30,
            ),
          ),
          (
            name: 'Month 2-4 (early gear, baseline zone)',
            phaseLevels: [20, 25, 30],
            gear: _gearProfiles['early']!,
            zone: RealLifeStats(
              strength: 50,
              intelligence: 50,
              social: 50,
              vitality: 50,
              clarity: 50,
              charisma: 50,
              willpower: 50,
            ),
          ),
          (
            name: 'Month 4-9 (mid gear, doingWell zone)',
            phaseLevels: [35, 40, 45, 50],
            gear: _gearProfiles['mid']!,
            zone: RealLifeStats(
              strength: 70,
              intelligence: 70,
              social: 70,
              vitality: 70,
              clarity: 70,
              charisma: 70,
              willpower: 70,
            ),
          ),
          (
            name: '9+ months (late gear, mastery zone)',
            phaseLevels: [55, 60, 65, 70, 75, 80, 85, 90, 95, 99],
            gear: _gearProfiles['late']!,
            zone: RealLifeStats(
              strength: 90,
              intelligence: 90,
              social: 90,
              vitality: 90,
              clarity: 90,
              charisma: 90,
              willpower: 90,
            ),
          ),
        ];

    for (final avatarClass in AvatarClass.values) {
      test('${avatarClass.name}: expected player journey', () {
        final buf = StringBuffer()
          ..writeln('  ${avatarClass.name.toUpperCase()} player journey:');

        for (final phase in journeyPhases) {
          buf.writeln('    ${phase.name}:');
          for (final level in phase.phaseLevels) {
            var totalWins = 0;
            var totalRuns = 0;

            for (final archetype in bossMonsters) {
              final winRate = simulateWinRate(
                level: level,
                avatarClass: avatarClass,
                archetype: archetype,
                slotRarities: phase.gear,
                realisticGear: true,
                profile: BuildProfile.typical,
                realLifeStats: phase.zone,
              );
              totalWins += (winRate * 500).round();
              totalRuns += 500;
            }

            final avg = totalWins / totalRuns;
            buf.writeln(
              '      L$level: ${(avg * 100).toStringAsFixed(1)}%',
            );
          }
        }

        expect(true, isTrue);
      });
    }
  });
}
